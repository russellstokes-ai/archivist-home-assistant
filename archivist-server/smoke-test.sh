#!/bin/sh
# Run on a local Linux Docker host with a free port 5056 and a loaded image.
# sh smoke-test.sh [local-image]
set -eu
cd "$(dirname "$0")"
export ARCHIVIST_IMAGE="${1:-archivist-server:local}"
export ARCHIVIST_AUTO_IDENTIFY=0 ARCHIVIST_BIND_ADDRESS=127.0.0.1
url=http://127.0.0.1:5056
docker compose version
docker image inspect "$ARCHIVIST_IMAGE" >/dev/null
command -v curl >/dev/null || { echo 'Install curl before testing.' >&2; exit 1; }

# Never use the installed project's .env, media directories or data volume.
fixtures=$(mktemp -d /tmp/archivist-smoke.XXXXXXXXXX)
project=$(basename "$fixtures" | tr 'A-Z.' 'a-z-')
compose() {
    docker compose -p "$project" --env-file /dev/null \
        -f compose.yaml -f compose.volumes.yaml "$@"
}
cleanup() {
    rc=$?
    trap - EXIT
    if [ "$rc" != 0 ]; then compose logs --tail=30 server >&2 || true; fi
    # Only this randomly named disposable project's volume is removed.
    compose down --volumes || rc=1
    rm -rf "$fixtures"
    exit "$rc"
}
trap cleanup EXIT
trap 'exit 1' HUP INT TERM
export ARCHIVIST_MEDIA_PATH="$fixtures/Book shelf"
export ARCHIVIST_AUDIO_HOST_PATH="$fixtures/Audio books"
export ARCHIVIST_COMICS_HOST_PATH="$fixtures/Comic books"
fixture() {
    mkdir "$1"
    printf '%s\n' "$2" > "$1/probe.txt"
    chmod 755 "$1"
    chmod 644 "$1/probe.txt"
}
fixture "$ARCHIVIST_MEDIA_PATH" books
fixture "$ARCHIVIST_AUDIO_HOST_PATH" audio
fixture "$ARCHIVIST_COMICS_HOST_PATH" comics

request() {
    curl -q --noproxy '*' --max-time 5 -fsS "$@"
}
start() {
    compose up -d --no-build "$@"
    test "$(compose port server 5056)" = '127.0.0.1:5056'
    id=$(compose ps -q server)
    attempts=60
    until [ "$(docker inspect -f '{{.State.Health.Status}}' "$id")" = healthy ]; do
        attempts=$((attempts - 1))
        [ "$attempts" -gt 0 ] || { echo 'Health check timed out.' >&2; exit 1; }
        sleep 2
    done
    health=$(request "$url/healthz")
    printf '%s\n' "$health"
    printf '%s\n' "$health" | grep -Fq '"ok":true'
    if [ "${ARCHIVIST_IMAGE##*:}" != local ]; then printf '%s\n' "$health" | grep -Fq "\"version\":\"${ARCHIVIST_IMAGE##*:}\""; fi
}

compose config --quiet
start
first_id=$id
mounts=$(docker inspect -f '{{range .Mounts}}{{println .Destination .Type .RW}}{{end}}' "$id")
for path in /media /extra-media/audiobooks /extra-media/comics; do
    printf '%s\n' "$mounts" | grep -Fxq "$path bind false"
done
printf '%s\n' "$mounts" | grep -Fxq '/data volume true'
compose exec -T server sh -ec '
    test "$(id -u)" = 10001
    test "$(id -g)" = 10001
    test "$(cat /media/probe.txt)" = books
    test "$(cat /extra-media/audiobooks/probe.txt)" = audio
    test "$(cat /extra-media/comics/probe.txt)" = comics
    test -s /data/archivist.db
    touch /tmp/archivist-check
'

# Claim the disposable server, then check the SQLite state after replacing the container.
request "$url/setup/status" | grep -Fq '"setupAllowed":true'
key=$(od -An -N24 -tx1 /dev/urandom | tr -d ' \n')
printf '{"token":"%s"}' "$key" | request -H 'X-Archivist-Action: 1' \
    -H 'Content-Type: application/json' --data-binary @- "$url/setup" >/dev/null
start --force-recreate
test "$first_id" != "$id"
request "$url/setup/status" | grep -Fq '"ownerConfigured":true'
printf '{"token":"%s"}' "$key" | request -H 'X-Archivist-Action: 1' \
    -H 'Content-Type: application/json' --data-binary @- "$url/session" >/dev/null
code=$(curl -q --noproxy '*' --max-time 5 -sS -o /dev/null -w '%{http_code}' "$url/api/sources")
test "$code" = 401
echo 'PASS: health, localhost port, three read-only libraries, owner persistence and API access controls.'
