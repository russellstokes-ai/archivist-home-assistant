# Archivist for Home Assistant

Install Archivist Server for ebooks, audiobooks, comics and PDFs. This is the QA channel for 64-bit ARM and Intel/AMD systems. The listing is public. The server image requires package read access.

1. In **Settings → Apps → Install app → ⋮ → Registries**, add `ghcr.io` with your GitHub username and a classic personal access token with `read:packages`.
2. [Add the Archivist repository to Home Assistant](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Frussellstokes-ai%2Farchivist-home-assistant).
3. Choose **Archivist → Install → Start → Open Web UI**.

Home Assistant offers **Update** on the same app when a new version is published here. [Setup, migration and backup](archivist/DOCS.md)
