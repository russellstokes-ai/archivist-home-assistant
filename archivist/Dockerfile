ARG BUILD_VERSION=1.0.0
FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
ARG BUILD_VERSION
ARG BUILD_ARCH
LABEL io.hass.version="${BUILD_VERSION}" io.hass.type="app" io.hass.arch="${BUILD_ARCH}"
RUN apk upgrade --no-cache && apk add --no-cache ca-certificates jq ffmpeg poppler-utils tesseract-ocr tesseract-ocr-data-eng unzip
COPY runtime-manifest.json /tmp/runtime-manifest.json
RUN set -eu; \
    case "$(apk --print-arch)" in x86_64) native_arch=amd64 ;; aarch64) native_arch=aarch64 ;; *) echo 'Unsupported architecture' >&2; exit 1 ;; esac; \
    BUILD_ARCH="${BUILD_ARCH:-$native_arch}"; \
    test "$BUILD_ARCH" = "$native_arch"; \
    case "$BUILD_ARCH" in amd64|aarch64) ;; *) echo 'Unsupported architecture' >&2; exit 1 ;; esac; \
    version="$(jq -er '.version' /tmp/runtime-manifest.json)"; \
    test "$BUILD_VERSION" = "$version"; \
    digest="$(jq -er --arg arch "$BUILD_ARCH" '.sha256[$arch] | select(test("^[0-9a-f]{64}$"))' /tmp/runtime-manifest.json)"; \
    file="Archivist-Server-${version}-Home-Assistant-${BUILD_ARCH}.zip"; \
    wget -q -O /tmp/runtime.zip "https://github.com/russellstokes-ai/archivist-home-assistant/releases/download/ha-server-${version}/${file}"; \
    printf '%s  %s\n' "$digest" /tmp/runtime.zip | sha256sum -c -; \
    mkdir -p /tmp/unpack /usr/share/archivist/notices; \
    unzip -p /tmp/runtime.zip archivist/archivist > /usr/bin/archivist; \
    unzip -p /tmp/runtime.zip archivist/run.sh > /run.sh; \
    unzip -q /tmp/runtime.zip 'archivist/notices/*' -d /tmp/unpack; \
    cp -R /tmp/unpack/archivist/notices/. /usr/share/archivist/notices/; \
    test -s /usr/bin/archivist; test -s /run.sh; \
    test -s /usr/share/archivist/notices/go-binary-build-info.txt; \
    chmod +x /run.sh /usr/bin/archivist; \
    ffprobe -version >/dev/null; \
    apk info -vv > /usr/share/archivist/notices/alpine-packages.txt; \
    cp /lib/apk/db/installed /usr/share/archivist/notices/alpine-installed-db.txt; \
    rm -rf /tmp/runtime.zip /tmp/unpack /tmp/runtime-manifest.json
EXPOSE 5056 5443
CMD ["/run.sh"]
