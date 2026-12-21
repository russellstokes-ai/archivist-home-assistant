# Archivist for Home Assistant

## Comic specials and annuals

Open **Find match**. Enter the title or series and the year on the cover. Leave the issue blank if you’re unsure. Choose **Search**, check the suggested issue, then select **Use issue** and confirm.

## Install

Add `https://github.com/russellstokes-ai/archivist-home-assistant` in **Settings → Apps → Install app → menu → Repositories**. Install **Archivist**, start it, and choose **Open Web UI**. The app requires Home Assistant with Supervisor and an amd64 or aarch64 host. It downloads the corresponding public runtime release and checks its SHA-256 against the included manifest. A GitHub login is not required. Installation requires internet access and the matching release files must be available.

## Restore or reconnect a book

In Library, open the three-dot menu and choose **Remove from library** to remove a listing for everyone. The original files, bookmarks and progress stay in place. To restore the entry, choose **Manage → Folders → Removed & missing**.

If you moved a file, scan its original folder first. Choose **Relink** on the missing entry and confirm the exact file. Only eligible files of the same size and format in the same source appear. If a drive is offline, reconnect it and rescan instead.

## Update an existing installation

Finish any file repairs and back up the app and media first. Open the installed **Archivist** entry in **Settings → Apps** and select **Update**. If the new version has not appeared yet, refresh the app store’s update list. An installation from this repository keeps its library, settings and access keys during the update.

## First run

Automatic online matching is on by default. It can send titles, creators, series, issue numbers and identifiers to catalogue services. Cover requests can also reveal reading choices. For local matching, switch off `auto_identify` and restart before adding folders. Manual catalogue searches still go online.

Open Archivist through Home Assistant. Create a user in **Admin → Users & access** and assign their libraries. They can sign in straight away with their own key. For direct administrator access, set a separate owner key in **Admin → Server & backups → Phone connection**. New administrators can choose **Add folder** on Shelf. **Skip for now** dismisses setup permanently. You can always use **Manage → Folders → Add folder**. Browse or enter a folder under `/media` or `/share`. The new folder is selected automatically. Choose **Scan library**, then **Identify & populate**. Owners can add another folder here at any time. Published books appear in **Library**. The database is stored under `/data`. The mapped media folders permit explicitly requested file operations.

For Android, use the direct server address and an access key. The Home Assistant ingress URL is for the web UI. Port 5056 is local HTTP. Optional HTTPS on port 5443 requires `remote_https: true` and readable certificate and key files in `/ssl`. Use HTTPS or a trusted private network for access away from home. Do not expose plain HTTP to the public internet.

Shelf and Library show square audiobook covers. The player uses a portrait book jacket. Assist checks for missing covers in libraries enrolled in Identify & populate. It can send the recording identifier, title, author and narrator to Audible UK and, if necessary, Audible US. Where the narrator is known, catalogue artwork must match that credit. To supply your own image, open **Find match → Edit manually → Upload cover** and choose a JPEG or PNG. Adjust the square crop for an audiobook. **Save cover only** leaves the title and review status unchanged.

In **Library**, open **⋮ → Change cover** on an audiobook. Where available, the language is shown with each recording. If there are several recordings, select one. Adjust the title or add a narrator, preview a result and choose **Save cover**. **Search metadata** changes book details separately. The cover is saved on the server. Your media files stay unchanged.

Open **Privacy Policy** during setup, on the unlock screen or from your profile menu.

## Reading profiles

Home Assistant ingress uses the shared administrator profile. For separate reading histories, create a profile for each reader in **Admin → Users & access** and sign in at the direct server address with that reader’s key. **My stats** is available on Shelf and in the profile menu. **Admin → Overview** shows library, discovery, storage and account totals.

## Reading offline

Sign in with your own profile once while online, then download a title before leaving the network. The Android app keeps your activity and saved positions on the device. It checks for changes when you return to the app and while it is open. If two devices changed the same position, check the sync notice before deciding where to resume.

With a compatible Android app, bookmarks, highlights and notes for server titles also follow your profile. Notes for books that exist only on the device stay there. Reading time and page counts for those books can sync without filenames or titles. The database backup includes synced profile data, so keep backups private.

In a browser, keep the reader open until a connection returns if an interrupted save is pending.

## Saving confirmed metadata

In **Manage → Folders**, open **Save metadata** for the folder, choose a destination and select **Save setting**. Only an administrator can enable file changes. These choices apply to future admin confirmations and completed edits. Scanning, automatic suggestions and other users’ edits never request a write.

- **Database only** is the default. The original files stay untouched.
- **Also save beside files** writes a small companion, for example `Dune.m4b.archivist.json`. Keep it with the book when moving your library. Archivist checks the file contents before recovering confirmed details on a new server. Each audiobook track has its own companion.
- **Embed when safe** also updates supported fields inside compatible MP3, M4A, M4B, EPUB and CBZ files. Filenames stay the same. Archivist stages and verifies the change, then saves a verified original in the same folder as `.archivist-<SHA256>.bak` before replacing the media. Allow space for two extra copies. Keep a separate backup of your library.

Audio uses album and album artist for the book title and author. This preserves track titles, performers and chapters. Comic archives use ComicInfo.xml. EPUB uses the book’s package metadata. Archivist leaves ambiguous, protected or incompatible layouts alone. PDF, CBR, CBT, ZIP, OGG, FLAC and WAV use companions only. A companion preserves more fields than the embedded tags. A restored file can supply details without automatically verifying an online edition.

Choose **Refresh status** to see completed, pending or failed files. **Companion only** means the original was left alone. For **out of date**, rescan and check the file before confirming again. For a failed save, check folder permissions, available space and any existing companion before using **Retry failed**. Read-only media retain the database edit. Switching destinations clears pending and failed requests. It does not undo completed changes.

## Updating from an earlier version

Back up Archivist before updating. Your library and review queue carry over. Use **Library → ⋮ → Archivist Assist** on existing books without repeating the scan. For previously scanned folders, choose **Identify & populate** to use the new automatic checks. For new files, choose **Manage → Folders → Scan & identify**, then **Scan library** and **Identify & populate**.

When online matching is enabled, Assist checks valid ISBNs with Open Library and can request missing details from Inventaire using the ISBN and linked record IDs. Comic lookup reuses Grand Comics Database series results. A provider delay leaves lookups pending for a later retry.

## Explore and listen

Open your profile in the top right and choose **Appearance**. **Default** uses Archivist teal, **Light** uses a pale background and **Dark** uses black. Each profile has its own choice in this browser. Open **My stats** to explore Reading Rhythm by day, week, month or year.

Atlas and Library group related genres together. For example, Sci-Fi includes Space Opera. A title can appear under several genres and still counts once in your library total. The original tags stay intact.

Atlas groups stars under 16 broad genres. Original subjects stay searchable. Select Genre, Format or Year to see the breakdown below the constellation. Large libraries show a selection of stars at first. Search for a title or zoom in to find more. In the player, select a track, skip 15 seconds or adjust speed. The meter follows chapters when markers are available. Select **Chapter** or **Track** to see progress through the whole book. If total duration is unknown, the meter uses tracks.

## Automatic file checks

Choose **Scan library**, then **Identify & populate**. You can leave the page. The server checks saved catalogue evidence and looks for matching verified books in the same folder. For eligible documents up to 128 MiB it also checks local titles and ISBNs in batches, using available text or cover readers. Catalogue results can trigger another check automatically.

Only corroborated identities can publish through these checks. They count under **Identified from files**. This step preserves manual choices, locked fields and audio track titles. It never moves or writes media.

Open **Needs review** and choose **Find match** to inspect an uncertain work. Where available, **Use file clues** helps fill in a search. A filename or a cover alone cannot confirm an identity.

## Scanning after repairs

Finish file changes before scanning. The server checks saved Archivist metadata against the full contents of the media file. For new files of 1 MiB or more, you can browse the library while checks continue in the background. You may see initial file details until the check succeeds. Leave the folder connected. Verification resumes after a restart. Subsequent scans reuse unchanged file details. Identify & populate waits for checks on the affected books and continues with the others. If the folder disconnects, reconnect it in the same location. The server will retry automatically.

After upgrading, run **Scan library** on folders with damaged titles. Confirmed edits and files stay untouched. Check **Needs review** for uncertain identities. A readable PDF can display its first page when no artwork is available.

On a touchscreen, swipe over the fitted Atlas to scroll. Zoom in to pan and use **Fit map** to return to page scrolling.

## Download a discovery report

After scanning a folder, open its **Scan & identify** page in **Manage → Folders** and choose **Download discovery report**. Download again after **Identify & populate** to include the latest results. The JSON includes relative filenames, so share it only with people you choose.

## Manage comic volumes

In **Manage → Bulk edit**, choose **Missing field → Genre** to find titles that Atlas cannot classify. Choose a genre and preview the changes. If you include the rest of a series, check the selected titles before saving. If a batch stops, completed changes are kept. Preview the remaining titles to continue.

In **Manage → Bulk edit → Comic volumes**, choose a library folder and search for a series. Editors see only libraries they can edit.

Each list covers one folder, series, reading volume and known series start year. It includes available single-issue comics and recognised comic PDFs with whole issue numbers. **Unassigned** means there is no clear volume. Gaps refer to numbers between the issues on hand. The list omits jumps over 100 and flags truncated results. Two copies with one number may be different printings.

Select up to 100 issues in one list. Set the reading volume, check the preview and apply. To reverse a correction, choose **Reset to inferred**. These changes stay in the server database across rescans. Files, issue numbers, catalogue decisions and publication status stay as they were.

## Catalogue connections

Open **Admin → Catalogue connections** as the owner. The top section manages optional connections. The lower section lists sources that work without a key. The server checks each new token before saving it. A failed check keeps the previous token.

- **Grand Comics Database** works anonymously. Choose **Connect** inside Home Assistant and enter your GCD username and password. You can also sign in over a direct HTTPS connection. Your browser encrypts the credentials for a single use on a local HTTP Home Assistant connection. Archivist sends them to GCD over HTTPS, verifies the result and stores only the token. If you see only the token field on port 5056, open the app from Home Assistant's sidebar. You can also use [a GCD token](https://github.com/GrandComicsDatabase/gcd-django/wiki/API#v2-authentication). Archivist limits anonymous lookups to 29 per rolling hour and reserves one request for sign-in. When guest lookups run out, sign-in can use your account allowance. If GCD itself pauses requests or sign-in has a cooldown, leave **Connect** open. The form opens automatically. When a provider pause ends, you have priority over background searches for one minute. Enter your details when the form appears. Archivist saves the issued token immediately and checks manually pasted tokens with one lookup. The signed-in limit is 80 requests per rolling hour. [GCD limits](https://github.com/GrandComicsDatabase/gcd-django/wiki/API#v2-rate-limits) still apply across clients.
- **Google Books** is optional. Enable the [Books API](https://console.cloud.google.com/apis/library/books.googleapis.com), restrict an API key to that service and connect it in **Admin → Catalogue connections**. Relevant manual searches can send the title, author or ISBN to Google. Choose **Review details** to check a book edition before saving.
- **Check connections** tests the five built-in catalogues using public examples.
- **ISBNLab** accepts [your server's own token](https://www.isbnlab.com/register). Run **Identify & populate** to retry unresolved books and recordings with identifiers. If the usual lookups find no reliable match, the server can send the ISBN or ASIN to ISBNLab. It checks the identifier, title and available author against the response. It skips conflicting identifiers. [ISBNLab terms](https://www.isbnlab.com/terms-of-use) apply to your library.
- **Metron** — Connect the [owner’s Metron token](https://metron.cloud/accounts/tokens/) in **Admin → Catalogue connections**. With automatic identification on, existing and new owner connections send series names and issue numbers for eligible unresolved comics to Metron, including earlier misses and issues waiting for GCD. This starts automatically on update in libraries that have run **Identify & populate**. To stop, remove the connection or turn off automatic identification. Editors can connect personal tokens in **Manage → Catalogues** for **Find match** only.

Metron and GCD work independently. Their counts can overlap. Metron checks a new issue about every four seconds while requests are available and honours [Metron’s limits](https://github.com/Metron-Project/metron/blob/master/api/RATELIMIT.md). An inconclusive result leaves the GCD queue intact. Existing matches, locked or manually edited records and saved review choices are protected. An automatic issue match does not confirm the printing or write to the comic file.
- **Crossref** needs no key. Enter a book DOI directly. An editor’s search or requested suggestions can also send the title and author or ISBN to Crossref when the first results are sparse.

Comic metadata may be adapted from [Grand Comics Database](https://www.comics.org/) or [Metron](https://metron.cloud/) under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). Keep attribution and the same licence when sharing adapted data. The licence does not grant cover artwork rights.

Use local HTTP only on a trusted home network. Encryption of the sign-in message cannot prevent someone changing a page delivered over HTTP. Use HTTPS for remote access. Choose **Replace** or **Remove** to change a connection. Running requests may finish and existing provider pauses stay in effect. Credentials live in separate private server files. Database exports omit these files. Protect Home Assistant backups. A GCD token in the Home Assistant configuration or an external token file takes precedence. Change that token there and restart. Clearing it restores any earlier GCD token saved through Archivist.

### Reading the comic queue

The discovery report includes eligible lookups for the selected source, overdue retries and the oldest due time. Other fields describe the server's shared request budget, any provider pause, and worker activity since startup. A retry can be due while the catalogue is paused. The server continues to use cached evidence. A broad search may need a more specific series, year or publisher.

## When a catalogue is busy

The progress bar counts local checks. After **Local checks complete**, you can use the folder again. The online counts show which books are still queued or waiting for another attempt. They are excluded from catalogue matches. When the comic catalogue has a request limit, Archivist shows the next opportunity to resume in your local time. It continues to check any available cached results.

Leave the server running for background lookups. They can take much longer than the local checks. A second scan is unnecessary unless your files have changed. To choose a match yourself, open **Needs review**. Manual comic lookups share the catalogue request limit.

## Consolidate genres

Atlas automatically groups related genres. To save a common genre on existing titles, sign in as the owner and open **Manage → Bulk edit → Reconcile genres**. Check up to 40 proposed changes and select **Apply changes**, then **Preview next batch**. Archivist preserves manual edits and original subjects. Ambiguous subjects, conflicting records and grouped works need individual review.

## Find a match

When you choose a match, check which details will change. A cover you selected stays in place. A different catalogue match can change linked artwork. Use the missing details filters to find gaps without sending confirmed titles back to review.

Owners start in **Manage → Folders**. Open **Needs review** for one folder or use the **Needs review** tab for the whole queue. Editors start in their assigned review queue. Use **Bulk edit** for changes across books. Owners can check scan jobs in **Activity** and manage people, keys and backups in **Admin**.

In **Library**, open **⋮** on a cover to choose **Archivist Assist**, **Enter ID**, **Edit details** or **Change cover**. Owners and editors see the menu for titles they can edit.

Use **Enter ID** for an ISBN, ASIN, GCD issue ID or Metron issue ID. You can paste a GCD or Metron issue link. ASIN lookup needs ISBNLab and Metron uses your connected account. Check the preview before confirming.

1. Choose **Archivist Assist** from the cover menu or **Find match** in **Needs review**.
2. Compare the file and cover with the suggestions. Edit the title or other clues and search again. For comics, you can search by story or series. Issue and publisher are optional. Keep the full range for a collection.
3. Search by title or paste an ISBN, ASIN or supported catalogue link. Compare options from the available catalogues. **Search wider** can help if the first results are poor.
4. Choose the matching title or edition, or **Edit manually**. Check the genre and year. **Match story** keeps a collection together. **Find this issue** looks up a related issue separately. For audio, compare narrators and runtimes. **Use cover only** changes the artwork without changing the title. If an ASIN cannot be verified, try a title and author search.
5. Choose **Confirm match** or **Confirm details**. Eligible titles leave **Needs review** and appear in **Library** and **Atlas** automatically. If a file needs attention, Assist explains why. A title deliberately kept unpublished stays unpublished. File updates follow your metadata settings.

## Backups and updates

Keep backups of the app data and your original media separately. Before a QA upgrade, retain a recoverable backup and the prior app version. A rollback may require restoring matching pre-upgrade data along with the earlier runtime.

After restoring a database, sign in again. Check profile keys, permissions and catalogue connections before reopening access. Reapply any revocations made since the backup.

Keep database exports private. They include file paths, account details and reading history. Catalogue keys are stored separately and may be included in a full Home Assistant backup.
