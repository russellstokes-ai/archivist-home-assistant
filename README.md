<p align="center">
  <img src="archivist/logo.png" alt="Archivist" width="112">
</p>

# Archivist Server

Bring your books, audiobooks and comics together on your own server. Browse covers, read or listen in the browser, and pick up where you left off. Give each reader a key, choose which libraries they can open and keep their reading histories separate.

**Version 1.0.3** · [Free for personal and household use](LICENSE.md) · [Latest release notes](archivist/CHANGELOG.md) · [Home Assistant guide](archivist/DOCS.md) · [Linux and NAS guide](archivist-server/README.md)

## What you can do

| Feature | How it works |
| --- | --- |
| **Your Shelf** | Continue a series and choose personalised suggestions for books, audio or comics. |
| **Read and listen** | Open a comic, switch chapters or resume an audiobook from your own Shelf. |
| **Find a match** | Compare editions in Archivist Assist. Keep your own corrections and upload missing covers. |
| **Explore Atlas** | Browse a constellation of titles by genre, format and publication year. |
| **Manage a collection** | Review uncertain matches, group comic volumes and preview changes across a series. |

## Choose where to run Archivist

| You have | Install with | Automatic online matching |
| --- | --- | --- |
| Home Assistant with Supervisor | [Home Assistant Apps](#home-assistant) | On by default |
| A Linux server or NAS running Docker Compose | [Standalone installer](#linux-and-nas) | Off by default |

Both options support 64-bit Intel/AMD and ARM hosts. Choose one installation for your library. Keep a backup of your media and server data before updating.

### Home Assistant

[**Add Archivist to Home Assistant**](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Frussellstokes-ai%2Farchivist-home-assistant)

1. Select **Archivist → Install**. The installer downloads and verifies the server for your hardware.
2. To keep automatic matching local, turn off `auto_identify` in **Configuration** before starting.
3. Select **Start → Open Web UI**. Choose **Add folder** and select a folder under `/media` or `/share`.

For manual installation, paste this address into **Settings → Apps → Install app → ⋮ → Repositories**.

```text
https://github.com/russellstokes-ai/archivist-home-assistant
```

[Home Assistant setup, updates and recovery](archivist/DOCS.md)

### Linux and NAS

Run the following on the Docker host for a new installation.

```sh
git clone https://github.com/russellstokes-ai/archivist-home-assistant.git
cd archivist-home-assistant/archivist-server
cp .env.example .env
```

Set `ARCHIVIST_MEDIA_PATH` in `.env` to an existing absolute media folder on the host. The default setup mounts it read-only. Run `sh install.sh` and open [Archivist on this host](http://127.0.0.1:5056) to create your owner key.

For a server without a browser, use the [NAS connection instructions](archivist-server/README.md#open-archivist) before enabling network access. [Full setup, updates and recovery](archivist-server/README.md)

## Build your library

Choose **Scan library → Identify & populate**. Open **Library** to see published titles or **Needs review** to check uncertain matches. Create a profile for each reader under **Admin → Users & access**.

Online matching can send titles, creators and identifiers to catalogue services. Manual searches and cover requests can also reveal reading choices. Open **Privacy Policy** from the profile menu for details.

## Get help

Start with [Home Assistant troubleshooting](archivist/DOCS.md#troubleshooting) or [Linux and NAS troubleshooting](archivist-server/README.md#troubleshooting). For [support](mailto:oracbot@gmail.com), include your server version, installation method and the exact error. Remove names, addresses, paths, keys and book details. Keep backups and discovery reports private.
