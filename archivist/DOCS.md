# Archivist for Home Assistant

## Installation

1. Use a GitHub account with read access to the Archivist server image. [Create a classic token with the read:packages scope](https://github.com/settings/tokens/new?description=Home%20Assistant%20Archivist&scopes=read%3Apackages).
2. In **Settings → Apps → Install app → ⋮ → Registries**, add `ghcr.io`. Enter your GitHub username and use the token as the password. If you already use credentials for this registry, use an account with access to the images you need. [Home Assistant registry settings](https://www.home-assistant.io/more-info/dockerhub-rate-limit/)
3. In the same menu, open **Repositories** and add `https://github.com/russellstokes-ai/archivist-home-assistant`. Choose **Archivist → Install → Start → Open Web UI**.

In Archivist, open **Settings → Server** to set the owner key, then **Settings → Library** to add media folders under `/media` or `/share`. Phone users connect on the local network through port 5056 with their own household keys.

## Updates and migration

Home Assistant shows an update when a higher version appears in this repository. Choose **Update** from the installed app. Take a backup first.

Already using another Archivist installation? A local app or a different repository has a separate Home Assistant identity and data directory. Keep a Home Assistant backup and export a database backup from the existing Archivist server. Stop the old server before starting this one on the same ports. Restore the Archivist database, confirm the media folders are mounted at the same paths, and check your catalogue and household access before removing the old installation. Keep a separate backup of the original media.
