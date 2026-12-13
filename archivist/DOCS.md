# Archivist for Home Assistant

## Install

Add `https://github.com/russellstokes-ai/archivist-home-assistant` in **Settings → Apps → Install app → menu → Repositories**. Install **Archivist**, start it, and choose **Open Web UI**. The app requires Home Assistant with Supervisor and an amd64 or aarch64 host. It downloads the corresponding public runtime release and checks its SHA-256 against the included manifest. A GitHub login is not required. Installation requires internet access and the matching release files must be available.

## Update an existing installation

Open the installed **Archivist** entry in **Settings → Apps** and select **Update**. If the new version has not appeared yet, refresh the app store’s update list. An installation from this repository keeps its library, settings and access keys during the update.

## First run

Open Archivist through Home Assistant. In **Admin → Server & backups**, set the access key for your phone or browser. New administrators can choose **Add folder** on Shelf. **Skip for now** dismisses setup permanently. You can always use **Manage → Folders → Add folder**. Browse or enter a folder under `/media` or `/share`. The new folder is selected automatically. Choose **Scan library**, then **Identify & populate**. Owners can add another folder here at any time. Published books appear in **Library**. The database is stored under `/data`. The mapped media folders permit explicitly requested file operations.

For Android, use the direct server address and an access key. The Home Assistant ingress URL is for the web UI. Port 5056 is local HTTP. Optional HTTPS on port 5443 requires `remote_https: true` and readable certificate and key files in `/ssl`. Use HTTPS or a trusted private network for access away from home. Do not expose plain HTTP to the public internet.

For audiobooks, Shelf and Library use artwork from the selected recording. Embedded and folder artwork can be used immediately. For recordings with a consistent Audible identifier, Assist can also fetch and cache the cover from Audible UK. A cover you have chosen manually takes priority.

## Reading profiles

Home Assistant ingress uses the shared administrator profile. For separate reading histories, create a profile for each reader in **Admin → Users & access** and sign in at the direct server address with that reader’s key. **My stats** is available on Shelf and in the profile menu. **Admin → Overview** shows library, discovery, storage and account totals.

## Saving confirmed metadata

In **Manage → Folders**, open **Save metadata** for the folder, choose a destination and select **Save setting**. Only an administrator can enable file changes. These choices apply to future admin confirmations and completed edits. Scanning, automatic suggestions and other users’ edits never request a write.

- **Database only** is the default. The original files stay untouched.
- **Also save beside files** writes a small companion, for example `Dune.m4b.archivist.json`. Keep it with the book when moving your library. Archivist checks the file contents before recovering confirmed details on a new server. Each audiobook track has its own companion.
- **Embed when safe** also updates supported fields inside compatible MP3, M4A, M4B, EPUB and CBZ files. Filenames stay the same. Archivist stages and verifies the change, then saves a verified original in the same folder as `.archivist-<SHA256>.bak` before replacing the media. Allow space for two extra copies. Keep a separate backup of your library.

Audio uses album and album artist for the book title and author. This preserves track titles, performers and chapters. Comic archives use ComicInfo.xml. EPUB uses the book’s package metadata. Archivist leaves ambiguous, protected or incompatible layouts alone. PDF, CBR, CBT, ZIP, OGG, FLAC and WAV use companions only. A companion preserves more fields than the embedded tags. A restored file can supply details without automatically verifying an online edition.

Choose **Refresh status** to see completed, pending or failed files. **Companion only** means the original was left alone. For **out of date**, rescan and check the file before confirming again. For a failed save, check folder permissions, available space and any existing companion before using **Retry failed**. Read-only media retain the database edit. Switching destinations clears pending and failed requests. It does not undo completed changes.

## Updating from an earlier version

Back up Archivist before updating. Your library and review queue carry over. Use **Find match** on existing books without repeating the scan. For new files, choose **Manage → Folders → Scan & identify**, then **Scan library** and **Identify & populate**.

When online matching is enabled, Assist checks valid ISBNs with Open Library and can request missing details from Inventaire using the ISBN and linked record IDs. Comic lookup reuses Grand Comics Database series results. A provider delay leaves lookups pending for a later retry.

## Explore and listen

Atlas groups stars by genre. Select Genre, Format or Year to see the breakdown below the constellation. Large libraries show a selection of stars at first. Search for a title or zoom in to find more. In the player, select a track, skip 15 seconds or adjust speed. The chapter list appears when chapter markers are available.

## Download a discovery report

After scanning a folder, open its **Scan & identify** page in **Manage → Folders** and choose **Download discovery report**. Download again after **Identify & populate** to include the latest results. The JSON includes relative filenames, so share it only with people you choose.

## Manage comic volumes

In **Manage → Bulk edit → Comic volumes**, choose a library folder and search for a series. Owners can also open Comic volumes from the folder details. Editors see only libraries they can edit.

Each list covers one folder, series, reading volume and known series start year. It includes available single-issue comics and recognised comic PDFs with whole issue numbers. **Unassigned** means there is no clear volume. Gaps refer to numbers between the issues on hand. The list omits jumps over 100 and flags truncated results. Two copies with one number may be different printings.

Select up to 100 issues in one list. Set the reading volume, check the preview and apply. To reverse a correction, choose **Reset to inferred**. These changes stay in the server database across rescans. Files, issue numbers, catalogue decisions and publication status stay as they were.

## Catalogue connections

Open **Admin → Catalogue connections** as the server owner. The four included sources work automatically. Grand Comics Database (GCD) also works anonymously. A dedicated token increases Archivist’s shared allowance from 30 to 80 requests in any rolling hour. One request can cover multiple issues. GCD limits apply across clients. A server pause can last longer than the local allowance suggests.

1. Sign in to [Grand Comics Database](https://www.comics.org/) and follow [GCD’s token instructions](https://github.com/GrandComicsDatabase/gcd-django/wiki/API#v2-authentication). Request the token directly from GCD. Keep the password and token private.
2. Open Archivist through Home Assistant. Paste only the token and choose **Test & save**. The test uses a fixed series query and counts as one request. A failed test leaves the existing key in place.
3. Use **Replace token** or **Remove** to change access. No restart is needed. A running lookup may finish. Changing keys does not reset request history or provider pauses.

The saved token lives in a separate private file in the server data directory. Archivist database exports omit it. Protect full Home Assistant backups as sensitive. If you set the optional `gcd_api_token` in Home Assistant configuration or provide an external token file, that configuration takes precedence and the web controls are read-only. Update it there and restart. Clearing an external setting restores any earlier token saved through Archivist.

### Reading the comic queue

The discovery report includes eligible lookups for the selected source, overdue retries and the oldest due time. Other fields describe the server's shared request budget, any provider pause, and worker activity since startup. A retry can be due while the catalogue is paused. The server continues to use cached evidence. A broad search may need a more specific series, year or publisher.

## When a catalogue is busy

The progress bar counts local checks. After **Local checks complete**, you can use the folder again. The online counts show which books are still queued or waiting for another attempt. They are excluded from catalogue matches. When the comic catalogue has a request limit, Archivist shows the next opportunity to resume in your local time. It continues to check any available cached results.

Leave the server running for background lookups. They can take much longer than the local checks. A second scan is unnecessary unless your files have changed. To choose a match yourself, open **Needs review**. Manual comic lookups share the catalogue request limit.

## Find a match

Owners start in **Manage → Folders**. Open **Needs review** for one folder or use the **Needs review** tab for the whole queue. Editors start in their assigned review queue. Use **Bulk edit** for changes across books. Owners can check scan jobs in **Activity** and manage people, keys and backups in **Admin**.

1. Choose **Find match** on a book in **Needs review** or **Library**. Readers cannot change matches.
2. Choose a suggestion or correct the title and author. For comics, enter the series and issue number. Add a publisher if known.
3. **Search catalogues** sends those clues to Open Library or the Grand Comics Database, even when automatic lookup is off. If the catalogue is busy, try again later.
4. Choose **Select**, check the details, then **Confirm match**. The change is saved to the catalogue. Your media files stay unchanged. For an unpublished work, the owner still chooses when to publish it.

## Backups and updates

Keep backups of the app data and your original media separately. Before a QA upgrade, retain a recoverable backup and the prior app version. A rollback may require restoring matching pre-upgrade data along with the earlier runtime.
