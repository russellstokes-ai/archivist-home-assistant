# Archivist Server on Linux and NAS

[Free for personal and household use](../LICENSE.md). Run Archivist with Docker Compose on a Linux host or a NAS with Docker access. [Latest release notes](../archivist/CHANGELOG.md). For Home Assistant with Supervisor, use the [Home Assistant installer](../README.md#home-assistant).

[Install](#install) · [Open Archivist](#open-archivist) · [Network access](#network-access) · [Backups](#backups) · [Updates](#updates) · [Troubleshooting](#troubleshooting)

## Install

You’ll need a 64-bit Intel/AMD (`amd64`) or ARM (`arm64`) Linux host, a local Docker Engine, Docker Compose v2 with `--wait` support, a shell, `curl` and `sha256sum`. The installer needs internet access. No GitHub login is required.

**1. Get the installer.** Run these commands on the Docker host. If you downloaded the repository as a ZIP, extract it and open its `archivist-server` folder instead.

```sh
git clone https://github.com/russellstokes-ai/archivist-home-assistant.git
cd archivist-home-assistant/archivist-server
```

**2. Choose your media folder.** For a new installation, run `cp .env.example .env`. Edit `.env` and set `ARCHIVIST_MEDIA_PATH` to an existing absolute folder on the Docker host. For example, use `ARCHIVIST_MEDIA_PATH='/mnt/Library'` if that is where your books are stored. Leave the other defaults in place for first setup.

On a NAS, mount any network share on the Docker host first. Check that the expected files are present, even if the folder exists. Grant user or group `10001` permission to read files and enter directories. The supplied mounts are read-only. Keep **Save metadata** set to **Database only**.

<details>
<summary>Optional · Separate folders for books, audiobooks and comics</summary>

Set these three additional lines in `.env`, replacing both example paths. The [extra mounts](compose.volumes.yaml) require both folders.

```dotenv
COMPOSE_FILE=compose.yaml:compose.volumes.yaml
ARCHIVIST_AUDIO_HOST_PATH='/mnt/Audiobooks'
ARCHIVIST_COMICS_HOST_PATH='/mnt/Comics'
```

| Host setting | Folder to add in Archivist |
| --- | --- |
| `ARCHIVIST_MEDIA_PATH` | `/media` |
| `ARCHIVIST_AUDIO_HOST_PATH` | `/extra-media/audiobooks` |
| `ARCHIVIST_COMICS_HOST_PATH` | `/extra-media/comics` |

</details>

**3. Start the server.** Run the installer from the folder containing `compose.yaml` and `.env`.

```sh
sh install.sh --check
sh install.sh
docker compose ps
```

The installer chooses the image for your hardware, checks its SHA-256 checksum and starts the server. To select a particular build, pass its version. For example, `sh install.sh 1.0.1` selects version 1.0.1.

<details>
<summary>Alternative for a fresh installation · Build the image locally</summary>

Keep the entire downloaded repository together, including the adjacent `archivist` folder. Leave `ARCHIVIST_IMAGE=archivist-server:local` in the new `.env`. The build downloads and verifies the server version listed in `../archivist/runtime-manifest.json`. It needs internet access.

```sh
docker compose build
docker compose up -d --wait
```

To test the local image with temporary sample folders before starting your library, run `sh smoke-test.sh archivist-server:local` between those commands. Port `5056` must be free.

</details>

## Open Archivist

The default address is local to the Docker host. On that computer, open [http://127.0.0.1:5056](http://127.0.0.1:5056).

For a NAS or headless server, open a terminal on your own computer. Replace `user@nas` with your SSH login and host, then leave the connection open while you use the same browser link.

```sh
ssh -N -L 127.0.0.1:5056:127.0.0.1:5056 user@nas
```

1. Choose a strong, unique **Owner access key** and select **Create access**. Save the key privately before enabling network access.
2. Choose **Add folder** on Shelf or **Manage → Folders → Add folder**. Select `/media` or a folder beneath it. For example, `/mnt/Library/Books` on the host appears as `/media/Books` with the example settings.
3. Choose **Scan library → Identify & populate**. Check **Library** for published titles and **Needs review** for uncertain matches.

### Privacy

Automatic online matching is off in the default Compose setup. To enable it, set `ARCHIVIST_AUTO_IDENTIFY=1` in `.env` and run `docker compose up -d`. Catalogue providers can receive your IP address, titles, creators, identifiers and issue numbers. Manual searches and cover requests can still go online when automatic matching is off. Read **Privacy Policy** in the profile menu.

## Network access

To use a trusted home network after creating the owner key, set `ARCHIVIST_BIND_ADDRESS` to the Docker host’s private IPv4 address in `.env`. Restrict TCP port `5056` to trusted clients and run `docker compose up -d`. Open `http://HOST-IP:5056` using that address. Create an individual key under **Admin → Users & access** for each reader.

Port `5056` uses plain HTTP. Never forward it to the public internet. For remote access, use a private network or a trusted HTTPS reverse proxy.

## Backups

Finish scans and file edits. In **Admin → Server & backups → Backup & recovery**, choose **Download backup**. Keep this database export private. It includes file paths, account details and reading history. Back up the original media separately.

For a full rollback, record your version, stop the server with `docker compose stop server` and back up the complete `archivist-data` volume mounted at `/data`, plus `.env` and your Compose files. Keep catalogue credentials and backups secure. Run `docker compose start server` to resume. Never share a live data volume between servers. **`docker compose down -v` deletes the data volume.**

### Restore a database

1. Save a current backup first. The web upload limit is 256 MiB. For larger databases, restore the complete volume with the server stopped.
2. Under **Backup & recovery**, select the saved `.db` file and choose **Verify & stage restore**. Once verified, run `docker compose restart server`. The backup replaces the current database. Later changes may be lost.
3. Sign in again and check reading positions, library access and catalogue connections. Revoke any keys or permissions removed after the backup.

Archivist keeps `archivist.db.before-restore` after a restore. Before another restore, stop the server and archive that copy with any matching `-wal` and `-shm` files outside the data volume. Archivist checks for this copy before accepting another restore.

## Updates

[Back up](#backups) first. Run `sh install.sh` in your existing installation folder for the latest stable standalone version. For a specific update, pass its version. The installer refuses downgrades. Keep your existing `.env` and Compose files. Check `docker compose ps`, open a title and verify a reader’s progress.

If an update fails after starting the server, the installer retains the previous `.env` image setting. The container or database may already have changed. Check `docker compose logs --tail=50 server` before restarting.

To roll back, stop the server and restore the previous image, configuration and matching pre-update data together. Avoid starting an older server against an upgraded database.

## Troubleshooting

| Problem | What to check |
| --- | --- |
| Installer fails | Check `docker compose version`, Docker access, available disk space and internet connectivity. If verification fails, keep the checksum check enabled. |
| Browser cannot connect | Run `docker compose ps` and `docker compose logs --tail=50 server`. Check port `5056` and whether you need the SSH tunnel. |
| An expected folder is empty | Check the host mount, permissions and container path. Reconnect a missing share in its original location before rescanning. |
| Library appears empty after an update | Stop before creating a new owner. Check the Compose project name and existing data volume. |

When asking for help, include the server version, host architecture, installation step and exact error. Remove names, addresses, paths, book details and credentials. Keep `.env`, backups, logs and discovery reports private.
