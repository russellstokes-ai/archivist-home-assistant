#!/usr/bin/env bash
# Exercise the public script before release. Only network downloads are replaced.
set -euo pipefail
images=$1
export FILE=$2 VERSION=$3 DIR=$images
export COMPOSE_PROJECT_NAME="archivist-install-test-$RANDOM"
echo "Testing the checksum failure and verified tarball paths."
(cd "$DIR" && sha256sum "$FILE" > SHA256SUMS)
mkdir -p "$RUNNER_TEMP/test-downloads"
cat > "$RUNNER_TEMP/test-downloads/curl" <<'SH'
#!/usr/bin/env bash
set -euo pipefail
target=${!#}
url=${@: -3:1}
case "$url" in
  "https://github.com/russellstokes-ai/archivist-home-assistant/releases/download/server-v$VERSION/$FILE") cp "$DIR/$FILE" "$target" ;;
  "https://github.com/russellstokes-ai/archivist-home-assistant/releases/download/server-v$VERSION/SHA256SUMS") cp "$DIR/SHA256SUMS" "$target" ;;
  "https://raw.githubusercontent.com/russellstokes-ai/archivist-home-assistant/main/archivist/runtime-manifest.json") cp ../archivist/runtime-manifest.json "$target" ;;
  *) echo "Unexpected request" >&2; exit 1 ;;
esac
SH
chmod +x "$RUNNER_TEMP/test-downloads/curl"
export PATH="$RUNNER_TEMP/test-downloads:$PATH"
cleanup() { docker compose down -v; }
trap cleanup EXIT
cp .env "$RUNNER_TEMP/original-env"
sed -i '1s/^./X/' "$DIR/SHA256SUMS"
if sh install.sh "$VERSION"; then exit 1; fi
cmp .env "$RUNNER_TEMP/original-env"
(cd "$DIR" && sha256sum "$FILE" > SHA256SUMS)
sh install.sh
sh install.sh --version
grep -Fx "ARCHIVIST_IMAGE=archivist-server:$VERSION" .env
diff <(grep -v '^ARCHIVIST_IMAGE=' "$RUNNER_TEMP/original-env") <(grep -v '^ARCHIVIST_IMAGE=' .env)
test "$(docker inspect -f '{{.State.Health.Status}}' "$(docker compose ps -q server)")" = healthy
