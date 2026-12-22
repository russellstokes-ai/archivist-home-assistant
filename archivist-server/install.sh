#!/bin/sh
# Start or update Archivist without loading .env as shell code.
set -eu
cd "$(dirname "$0")"
die() { printf '%s\n' "$*" >&2; exit 1; }
require() { command -v "$1" >/dev/null 2>&1 || die "Install $1 first."; }
usage() { echo 'Usage: sh install.sh [VERSION | --check | --version]'; }
[ "$#" -le 1 ] || { usage; exit 2; }
arg=${1:-}
case "$arg" in
    --help|-h) usage; exit 0 ;;
    --check|--version|'') ;;
    *) printf '%s\n' "$arg" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+(-(qa|rc)\.[0-9]+)?$' || die 'Use a version such as 1.0.0.' ;;
esac
for bin in docker curl sha256sum mktemp awk sed; do require "$bin"; done
docker compose version >/dev/null || die 'Docker Compose v2 is required.'
docker compose up --help | grep -q -- '--wait-timeout' || die 'Update Docker Compose to a version with --wait-timeout.'
[ -f .env ] && [ ! -L .env ] || die 'Copy .env.example to .env and set ARCHIVIST_MEDIA_PATH first.'
[ -z "${ARCHIVIST_IMAGE:-}" ] || die 'Unset ARCHIVIST_IMAGE in the shell first. The installer uses .env.'
docker compose config --quiet || die 'Check .env and the selected Compose files.'
platform=$(docker version --format '{{.Server.Os}}/{{.Server.Arch}}')
case "$platform" in
    linux/amd64) arch=amd64 ;;
    linux/arm64) arch=arm64 ;;
    *) die "Unsupported Docker platform $platform. Use Linux amd64 or arm64." ;;
esac
if [ "$arg" = --version ]; then
    docker compose ps server
    exit 0
fi
# Read just the configured media mounts. Preserve spaces and escaped quotes.
paths=$(docker compose config --format json | awk '
  /^[[:space:]]*"source":/ {
    path=$0
    sub(/^[[:space:]]*"source":[[:space:]]*"/, "", path)
    sub(/",?$/, "", path)
    gsub(/\\"/, "\"", path)
    gsub(/\\\\/, "\\", path)
  }
  /"target":[[:space:]]*"\/(media|extra-media\/[^"]+)"/ {print path}
')
if [ -n "$paths" ]; then
    while IFS= read -r media; do
        [ -d "$media" ] || die "Media directory missing: $media"
    done <<EOF
$paths
EOF
fi
if [ "$arg" = --check ]; then
    echo "Ready for Linux $arch. Confirm your media share is mounted and readable by UID 10001."
    exit 0
fi
umask 077
work=$(mktemp -d ./.archivist-install.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
trap 'exit 1' HUP INT TERM
if command -v flock >/dev/null 2>&1; then
    exec 9<.
    flock -n 9 || die 'An installation is already in progress.'
fi
repo=russellstokes-ai/archivist-home-assistant
get() {
    curl -q -fsSL --proto '=https' --proto-redir '=https' --retry 3 --connect-timeout 15 --max-time 1200 "$1" -o "$2"
}
# Compare numeric components, with qa < rc < stable for the same base version.
newest() {
    awk -F'[.-]' '
      /^[0-9]+\.[0-9]+\.[0-9]+(-(qa|rc)\.[0-9]+)?$/ {
        rank = $4 == "qa" ? 1 : ($4 == "rc" ? 2 : 3)
        key = sprintf("%012d.%012d.%012d.%d.%012d", $1, $2, $3, rank, $5)
        if (key > best) {best=key; version=$0}
      }
      END {print version}
    '
}
version=$arg
if [ -z "$version" ]; then
    # Follow stable versions by default. Previews require an explicit version.
    get "https://api.github.com/repos/$repo/releases?per_page=100" "$work/releases.json" ||
        die 'Cannot list public releases. Retry later or specify a known version.'
    version=$(grep -Eo '"tag_name"[[:space:]]*:[[:space:]]*"server-v[0-9]+[.][0-9]+[.][0-9]+"' "$work/releases.json" |
        sed 's/.*server-v//;s/"$//' | newest)
    [ -n "$version" ] || die 'No public standalone release found. Check available versions before retrying.'
fi
printf '%s\n' "$version" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+(-(qa|rc)\.[0-9]+)?$' || die 'Invalid release version.'
[ "$(printf '%s\n' "$version" | wc -l)" -eq 1 ] || die 'Specify a single release.'
# Check the saved image and any container left by a previous update attempt.
configured=$(docker compose config --images)
container=$(docker compose ps --all -q server)
existing=
if [ -n "$container" ]; then
    existing=$(docker inspect --format '{{.Config.Image}}' "$container")
    if [ "$existing" = archivist-server:local ]; then
        live=$(docker compose exec -T server wget -qO- http://127.0.0.1:5056/healthz |
            sed -n 's/.*"version":"\([^"]*\)".*/\1/p' | newest)
        [ -n "$live" ] || die 'Start the local build first so its version can be checked.'
        existing=archivist-server:$live
    fi
fi
installed=$(printf '%s\n' "$configured" "$existing" | sed -n 's/^archivist-server://p' | newest)
if [ -n "$installed" ] && [ "$(printf '%s\n' "$version" "$installed" | newest)" != "$version" ]; then
    die "Refusing downgrade from $installed to $version. Restore the matching image, settings and database backup together."
fi
url="https://github.com/$repo/releases/download/server-v$version"
image="archivist-server:$version"
archive="archivist-server-$version-linux-$arch.tar.gz"
echo "Downloading Archivist $version for $arch."
get "$url/SHA256SUMS" "$work/sums" || die 'Standalone release unavailable. Your installation is unchanged.'
hash=$(awk -v file="$archive" '$2==file {print $1}' "$work/sums")
[ "${#hash}" -eq 64 ] && printf '%s\n' "$hash" | grep -Eq '^[a-f0-9]{64}$' || die 'Missing or invalid checksum.'
get "$url/$archive" "$work/$archive"
(cd "$work" && printf '%s  %s\n' "$hash" "$archive" | sha256sum -c -)
docker load --input "$work/$archive"
test "$(docker image inspect --format '{{.Os}}/{{.Architecture}}' "$image")" = "$platform" || die 'Unexpected image platform.'
awk -v tag="$image" '
  /^[[:space:]]*(export[[:space:]]+)?ARCHIVIST_IMAGE[[:space:]]*=/ {next}
  {print}
  END {print "ARCHIVIST_IMAGE=" tag}
' .env > "$work/env"
if ! ARCHIVIST_IMAGE="$image" docker compose up -d --no-build --wait --wait-timeout 150 server; then
    die 'Archivist did not become healthy. The previous image setting was retained. Check docker compose logs server before restarting.'
fi
mv "$work/env" .env
echo "Archivist $version is healthy. Open the published address below."
docker compose port server 5056
