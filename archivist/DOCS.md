# Archivist for Home Assistant

## Install

Add `https://github.com/russellstokes-ai/archivist-home-assistant` in **Settings → Apps → Install app → menu → Repositories**. Install **Archivist**, start it, and choose **Open Web UI**. The app requires Home Assistant with Supervisor and an amd64 or aarch64 host. It downloads the corresponding public runtime release and checks its SHA-256 against the included manifest. A GitHub login is not required. Installation requires internet access and the matching release files must be available.

## Update an existing installation

Open the installed **Archivist** entry in **Settings → Apps** and select **Update**. If the new version has not appeared yet, refresh the app store’s update list. An installation from this repository keeps its library, settings and access keys during the update.

## First run

Open Archivist through Home Assistant. In **Admin → Server & backups**, set the access key for your phone or browser. Open **Manage → Archivist Assist → Add folder**. Browse or enter a folder under `/media` or `/share`. The new folder is selected automatically. Choose **Scan library**, then **Identify & populate**. Owners can add another folder here at any time. Published books appear in **Library**. The database is stored under `/data`; the mapped media folders permit explicitly requested file operations.

For Android, use the direct server address and an access key; the Home Assistant ingress URL is for the web UI. Port 5056 is local HTTP. Optional HTTPS on port 5443 requires `remote_https: true` and readable certificate and key files in `/ssl`. Use HTTPS or a trusted private network for access away from home. Do not expose plain HTTP to the public internet.

For audiobooks, Shelf and Library use artwork from the selected recording. Embedded and folder artwork can be used immediately. For recordings with a consistent Audible identifier, Assist can also fetch and cache the cover from Audible UK. A cover you have chosen manually takes priority.

## Refresh a library after upgrading to QA123

Back up Archivist before updating. In **Manage**, choose a source, run **Scan library**, then **Identify & populate**. Repeat for each source. This refreshes existing file clues and retries earlier misses. Review any groups where the files give conflicting titles. Manual groups and confirmed choices take priority.

When online matching is enabled, Assist checks valid ISBNs with Open Library and can request missing details from Inventaire using the ISBN and linked record IDs. Comic lookup reuses Grand Comics Database series results. A provider delay leaves lookups pending for a later retry.

## Explore and listen

Atlas groups stars by genre. Large libraries show a selection of stars at first. Search for a title or zoom in to find more. In the player, select a track, skip 15 seconds or adjust speed. The chapter list appears when chapter markers are available.

## Download a discovery report

After scanning a folder, select it in **Manage → Archivist Assist** and choose **Download discovery report**. Download again after **Identify & populate** to include the latest results. The JSON includes relative filenames, so share it only with people you choose.

## Review catalogue suggestions

In **Manage**, choose a library folder and open **Needs review** after **Identify & populate**. Select **Review work** to see candidates for that title. A saved suggestion appears immediately. With automatic lookup enabled, the server also searches when it needs more evidence. Choose the matching book or comic issue and confirm it. A comic issue family identifies the story’s issue while leaving the printing open. You can still review the file details and decide when to publish the work.

## Backups and updates

Keep backups of the app data and your original media separately. Before a QA upgrade, retain a recoverable backup and the prior app version. A rollback may require restoring matching pre-upgrade data along with the earlier runtime.
