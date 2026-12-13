#!/usr/bin/env bash
set -Eeuo pipefail
cd "$(dirname "$0")/.."
case "$(uname -m):${ADDON_ARCH:?}" in x86_64:amd64|aarch64:aarch64) ;; *) exit 1 ;; esac
scratch=$(mktemp -d)
container="archivist-public-ci-${RANDOM}-${RANDOM}"
network="archivist-public-net-${RANDOM}-${RANDOM}"
image="archivist-public-ci:${ADDON_ARCH}-${RANDOM}"
cleanup() {
  result=$?
  if [ "$result" -ne 0 ]; then docker logs "$container" 2>&1 || true; fi
  docker rm -f "$container" >/dev/null 2>&1 || true
  docker network rm "$network" >/dev/null 2>&1 || true
  docker image rm "$image" >/dev/null 2>&1 || true
  # The hosted runner removes the temporary directory, including root-owned app data.
}
trap cleanup EXIT
version=$(jq -er '.version' archivist/runtime-manifest.json)
digest=$(jq -er --arg arch "$ADDON_ARCH" '.sha256[$arch] | select(test("^[0-9a-f]{64}$"))' archivist/runtime-manifest.json)
test "$(sed -n 's/^version: *//p' archivist/config.yaml)" = "$version"
! grep -q '^image:' archivist/config.yaml
# GitHub-hosted runners share the anonymous REST API quota. The event
# carries the repository visibility. Still clone and download without auth.
if [[ -n ${GITHUB_EVENT_PATH:-} ]]; then
  jq -e '.repository.full_name == "russellstokes-ai/archivist-home-assistant" and .repository.private == false' "$GITHUB_EVENT_PATH" >/dev/null
else
  curl -fsSL https://api.github.com/repos/russellstokes-ai/archivist-home-assistant | jq -e '.private == false' >/dev/null
fi
echo 'Checking anonymous Home Assistant repository clone'
GIT_TERMINAL_PROMPT=0 GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 \
  git -c credential.helper= clone --quiet --recursive --depth=1 --shallow-submodules \
  https://github.com/russellstokes-ai/archivist-home-assistant "$scratch/anonymous-clone"
test -s "$scratch/anonymous-clone/repository.yaml"
asset="Archivist-Server-${version}-Home-Assistant-${ADDON_ARCH}.zip"
echo "Checking anonymous download for $ADDON_ARCH"
curl -fsSL --retry 3 --retry-delay 3 "https://github.com/russellstokes-ai/archivist-home-assistant/releases/download/ha-server-${version}/${asset}" -o "$scratch/runtime.zip"
printf '%s  %s\n' "$digest" "$scratch/runtime.zip" | sha256sum -c -
python3 - "$scratch/runtime.zip" <<'PY'
import struct
import sys
from pathlib import Path
from zipfile import ZipFile

with ZipFile(sys.argv[1]) as archive:
    for name in ("icon.png", "logo.png"):
        path = Path("archivist", name)
        artwork = path.read_bytes()
        if artwork[:8] != b"\x89PNG\r\n\x1a\n" or artwork[12:16] != b"IHDR":
            raise SystemExit(f"{path} has an invalid PNG header")
        width, height = struct.unpack(">II", artwork[16:24])
        if not width or not height or (name == "icon.png" and width != height):
            raise SystemExit(f"{path} has invalid dimensions {width}x{height}")
        if artwork != archive.read(path.as_posix()):
            raise SystemExit(f"{path} differs from the artwork in the release")
PY
unzip -p "$scratch/runtime.zip" archivist/archivist > "$scratch/expected-server"
expected=$(sha256sum "$scratch/expected-server" | cut -d ' ' -f1)
docker build --build-arg BUILD_VERSION="$version" --build-arg BUILD_ARCH="$ADDON_ARCH" -t "$image" archivist
test "$(docker image inspect -f '{{ index .Config.Labels "io.hass.version" }}' "$image")" = "$version"
test "$(docker image inspect -f '{{ index .Config.Labels "io.hass.arch" }}' "$image")" = "$ADDON_ARCH"
test "$(docker image inspect -f '{{ index .Config.Labels "io.hass.type" }}' "$image")" = app
test "$(docker run --rm --entrypoint sha256sum "$image" /usr/bin/archivist | cut -d ' ' -f1)" = "$expected"
case "$ADDON_ARCH:$(docker run --rm --entrypoint uname "$image" -m)" in amd64:x86_64|aarch64:aarch64) ;; *) exit 1 ;; esac
mkdir -p "$scratch/data" "$scratch/media"
printf '0123456789' > "$scratch/media/CI audio.mp3"
printf '%s\n' '{"data_path":"/data","listen":"0.0.0.0:5056","allow_lan":true,"auto_identify":false}' > "$scratch/data/options.json"
python3 - "$scratch/probe.wav" <<'PY'
import sys, wave
with wave.open(sys.argv[1], 'wb') as audio:
    audio.setparams((1, 2, 8000, 8000, 'NONE', 'not compressed'))
    audio.writeframes(b'\0\0' * 8000)
PY
docker network create --subnet 172.30.32.0/23 --gateway 172.30.32.1 "$network" >/dev/null
start() {
  docker run -d --name "$container" --network "$network" --ip 172.30.32.3 -e ARCHIVIST_HA_INGRESS_SETUP=1 -p 127.0.0.1::5056 \
    -v "$scratch/data:/data" -v "$scratch/media:/media:ro" -v "$scratch/probe.wav:/tmp/probe.wav:ro" "$image" >/dev/null
  port=$(docker port "$container" 5056/tcp | sed -n 's/^127\.0\.0\.1://p')
  origin="http://127.0.0.1:$port"
  for _ in $(seq 1 60); do
    if response=$(curl -fsS "$origin/healthz" 2>/dev/null); then
      printf '%s' "$response" | jq -e --arg v "$version" '.ok == true and .version == $v' >/dev/null
      return
    fi
    sleep 1
  done
  return 1
}
start
test "$(docker exec "$container" ffprobe -v error -select_streams a:0 -show_entries stream=codec_name -of default=noprint_wrappers=1:nokey=1 /tmp/probe.wav)" = pcm_s16le
python3 checks/protocol-smoke.py --origin "$origin" --source /media --state-out "$scratch/state.json" --ingress-network "$network" --ingress-container "$container"
docker rm -f "$container" >/dev/null
start
python3 checks/protocol-smoke.py --origin "$origin" --verify-state "$scratch/state.json"
echo 'PASS: public archive, image identity, health, ffprobe and persistence'
