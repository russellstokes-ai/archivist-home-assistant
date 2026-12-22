#!/usr/bin/env bash
# Exercise the public script before release. Only network downloads are replaced.
set -euo pipefail
images=$1
export FILE=$2 VERSION=$3 DIR=$images
export COMPOSE_PROJECT_NAME="archivist-install-test-$RANDOM"
echo "Testing release selection, quoted paths, archive verification and downgrade protection."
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
  "https://api.github.com/repos/russellstokes-ai/archivist-home-assistant/releases?per_page=100")
    # A newer Home Assistant tag and unrelated releases must be ignored.
    printf '[{"tag_name":"ha-server-99.0.0"},{"tag_name":"server-v88.0.0-qa.1"},{"tag_name":"server-v99.0.0-rc.1"},{"tag_name":"server-v0.9.9"},{"tag_name": "server-v%s"},{"tag_name":"server-v0.1.0"}]\n' "$VERSION" > "$target" ;;
  *) echo "Unexpected request" >&2; exit 1 ;;
esac
SH
chmod +x "$RUNNER_TEMP/test-downloads/curl"
export PATH="$RUNNER_TEMP/test-downloads:$PATH"
cleanup() { docker compose down -v; }
trap cleanup EXIT
mkdir -p "$RUNNER_TEMP/QA \"Quoted\" Library"
sed -i "s|^ARCHIVIST_MEDIA_PATH=.*|ARCHIVIST_MEDIA_PATH='$RUNNER_TEMP/QA \"Quoted\" Library'|" .env
sh install.sh --check
cp .env "$RUNNER_TEMP/original-env"
sed -i '1s/^./X/' "$DIR/SHA256SUMS"
if sh install.sh "$VERSION"; then exit 1; fi
cmp .env "$RUNNER_TEMP/original-env"
(cd "$DIR" && sha256sum "$FILE" > SHA256SUMS)
case "$VERSION" in *-*) sh install.sh "$VERSION" ;; *) sh install.sh ;; esac
sh install.sh --version
grep -Fx "ARCHIVIST_IMAGE=archivist-server:$VERSION" .env
diff <(grep -v '^ARCHIVIST_IMAGE=' "$RUNNER_TEMP/original-env") <(grep -v '^ARCHIVIST_IMAGE=' .env)
test "$(docker inspect -f '{{.State.Health.Status}}' "$(docker compose ps -q server)")" = healthy
started=$(docker compose ps -q server)
cp .env "$RUNNER_TEMP/installed-env"
if sh install.sh 0.9.9 > "$RUNNER_TEMP/downgrade" 2>&1; then exit 1; fi
grep -F "Refusing downgrade from $VERSION to 0.9.9" "$RUNNER_TEMP/downgrade"
cmp .env "$RUNNER_TEMP/installed-env"
test "$(docker compose ps -q server)" = "$started"
