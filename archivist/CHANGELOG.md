# Changelog

## 1.1.1

- Keep your place in Library and Shelf during refreshes. Unchanged covers stay visible and newer searches cancel older requests.
- Pan and zoom Atlas with fewer redraws.
- Switch between Find match, Edit details and Cover in Archivist Assist. Save artwork on its own or alongside your corrections.
- Restore Metadata Review under Manage → Bulk edit and improve the visibility of selected controls in light and dark themes.
- Load the server website faster with compressed scripts and styles. The browser checks for changed files after updates.

## 1.1.0

- Search across titles, series and creators. Open a contributor to see their roles and other works in your library.
- Review metadata changes before applying them. Check field history and undo supported edits under Manage → Bulk edit → Metadata.
- Keep your place in Atlas when you tap away from a selection. Reopen the details or close them to clear the selection.
- Download a personal Year in Books PDF for a completed year with recorded activity.
- Keep existing covers visible while the library refreshes.

Back up your Archivist data and media before updating. Existing installations keep their library and connection settings. Metadata history starts with edits made through the new review tools.

## 1.0.6

- More of the interface follows your browser language, including search, cover selection, file reviews, playback, administration and accessibility labels.
- Keep names, titles, file paths and saved metadata in their original form. No rescan required.

## 1.0.5

- Read supported comics and ebooks in a two-page spread on large Android screens with a compatible Archivist app. Switch back to a single page at any time.
- Use the keyboard or mouse wheel to turn pages on supported Android desktop setups.
- More labels follow your browser language across Library, Shelf, Atlas, Stats, reader controls, setup and administration. Book titles and metadata stay in their original language.

## 1.0.4

- Open an Atlas category or author to see individual titles, even if Library was last in Series mode. Edit the search to look beyond that author.
- Library refreshes after returning from the browser reader. Paging uses the latest results, and a temporary server outage keeps the previous view available.
- Shelf aligns audiobook and book covers within a series. Narrow controls and long labels have more room.
- Library, Atlas, Continue and Stats use the same series when the files agree and the title has no recorded series.
- A short search in the metadata editor keeps previous matches usable. Atlas explains when a library exceeds the current size limit.
- Whole-book progress uses known track durations immediately. A short final ebook section can count as finished when it fits on screen.

## 1.0.3

- Continue stays first on your Shelf. Open a series to resume a title or see the next numbered volume.
- Choose Books, Audio or Comics for suggestions based on your own progress, favourites and ratings. Each reader sees only titles in their libraries.
- Expand Favourites, Collections by genre or Recently added when you want them.
- Cover and stack transitions respect reduced motion preferences.
- The updated privacy policy and third-party notices are available offline.

Back up your server data and media before updating. Your library and sign-in stay in place.

## 1.0.2

- Library remembers filters and sort order. Numbered titles sort naturally in both directions.
- Series shows progress and gaps in numbered runs.
- Atlas keeps stars and labels together while you pan and zoom.
- Find match can suggest Wikidata records for comics without issue numbers, including annuals and specials.
- Identified LibriVox recordings can use matching Internet Archive cover art.

Back up your server data and media before updating. Your existing library and sign-in remain in place.

## 1.0.1

- Switch between Titles and Series in Library. Open a series to see its volumes and your next read.
- Sort by publication year or series order. Numbered issues now sort in sequence, including fractional issues.
- Pinch to zoom around your fingers and pan long comic pages. Double-tap a blank margin for full screen or a speech bubble to enlarge it.
- Common controls follow your browser language. Untranslated text stays in English.

Back up your server data and media before updating. Existing libraries do not need a rescan.

## 1.0.0

Archivist Server is available for personal and household self-hosting on Home Assistant, Linux and NAS. Before updating, back up your server data and original media.

- Update the server network and text libraries and the browser sign-in library. Refresh the runtime image and installed packages.
- Save the file inventory and book groups together. A failed scan keeps the previous catalogue intact.
- Reject incomplete or inconsistent database restores before a restart.
- Retry temporary artwork failures and use a valid cached alternative if an image is damaged.
- Keep ten-letter titles such as Bloodlines in title search. Use Enter ID for a letter-only ASIN.

## 0.10.0-qa.157

- Keep the current browser signed in when you change the owner key. Other owner sessions close.
- Warn before staging a second restore if the prior recovery snapshot still exists.
- Refuse newer database formats before changing data on startup or restore.

## 0.10.0-qa.156

- Find match keeps comics in comic search. Choose “Search as a book” to switch.
- For annuals and specials, search by title and cover year without knowing the issue number.
- Wider searches keep your edits to the series, issue, publisher and year. Saved matches stay intact.

## 0.10.0-qa.155

- Atlas fills missing comic genres from reliable issue and series information. Existing genres, protected edits and original files stay intact.
- In Manage → Bulk edit, the missing genre filter now follows Atlas. Preview genre changes across a series, then save in batches.
- Atlas shows small percentages as decimals. Removed titles no longer appear in the available catalogue.

## 0.10.0-qa.154

- Read from your saved comic page while nearby pages load. A thin line under the toolbar tracks their progress.
- Find matches, edit details and choose covers in one place. Review files one at a time from Manage → Bulk edit.
- Correct a book or comic’s type and switch back to automatic detection at any time.
- Preview genre changes in groups of 40. Protected edits and original subjects are preserved.
- Keep unchanged covers on screen during refreshes. Fixed opening Now without a recent selection.

## 0.10.0-qa.153

- Upload a JPEG or PNG in Edit manually. Save the cover on its own, or with the corrected details. Preview and adjust a square crop for a recording.
- Check the five built-in catalogue connections from Admin. Connect Google Books with a restricted Books API key to review book editions within Assist.
- Find match reports catalogue activity and can check a known comic source range in both GCD and Metron. Source issues remain references.
- Recognise saved stories and collected volumes when the title, series and file evidence agree. Keep catalogue verification separate.
- Resolve Inventaire ISBN redirects. Check additional audiobook artwork and retain verified recording covers when filling genre and year.

## 0.10.0-qa.152

- Find match accepts titles, IDs and supported catalogue links. Compare suggestions from multiple catalogues and keep earlier results if a search fails.
- Compare audiobook recordings by narrator, runtime and edition. Save a cover separately or confirm a title. Missing artwork gets another chance after updating.
- Match a whole comic story or look up a related issue without replacing the collection. Keep edition identifiers separate.
- Atlas groups related genres under 16 headings and keeps original subjects searchable.

## 0.10.0-qa.151

- Open your profile and choose **Appearance** for Default (teal), Light or Dark (black). Each browser remembers your choice per profile.
- Edit search clues in **Find match** or enter details manually. Keep a comic story separate from the issues it spans.
- Check for missing genre and year before confirming. Eligible titles leave review and appear in Library and Atlas.
- Explore individual titles in Atlas and see your Reading Rhythm in **My stats**.
- Follow audiobook chapters or switch to whole-book progress. Saved rewinds survive a lost server reply.

## 0.10.0-qa.150

- Sign in to GCD when anonymous searches run out. If GCD requests a pause, leave Connect open for priority when it ends.
- Check individual comic stories against their source issues and use verified genres and years in Atlas.
- Retry missing audiobook artwork while keeping your selected covers.
- Restore confirmed titles held by old filename warnings. Removed and deliberately unpublished titles stay out of Library.

## 0.10.0-qa.149

- Search more editions and comic stories in Archivist Assist. Compare artwork, language and issue details.
- Retry GCD sign-in independently of catalogue pauses. Keep Metron available during GCD delays.
- Fill missing genres from verified comic runs while preserving manual edits.
- Remove and restore library entries without deleting files. Reconnect missing files from Manage.

## 0.10.0-qa.148

- Find a book under each of its genres in Atlas and Library. A search for Sci-Fi also finds Space Opera. Your original tags stay unchanged.
- See the same publication year in Atlas, Library and the discovery report. The report also lists genre groups and identifies verified portrait covers.
- Use a compatible app to find files with missing or conflicting details. Owners and editors see only files they can edit.
- Open the Privacy Policy from setup, the unlock screen or your profile menu.

## 0.10.0-qa.147

- Filter for missing details by format. A missing cover, genre or year no longer sends a confirmed title back to review.
- Preview the fields a match would change. Keep manually selected artwork and see a warning if a different match could change the catalogue cover.
- Recover missing covers, publication years and genres for eligible confirmed books in the background. Preserve manual edits and locked fields.
- Recover a browser audiobook save after a lost connection. Position and listening time save together, so a retry counts the time once.
- Keep a saved metadata check pending when a drive disconnects during verification.
- Retry first-time setup after a failed sign-in and keep the existing owner key if a replacement fails.
- Reject damaged or unassigned reader records before restoring a backup.
- Prevent an open audiobook or book from saving progress to a different profile. Sync honours library permissions when a title spans multiple folders.
- Restore reading and listening activity, goals, achievements, bookmarks and notes on another signed-in Android device. Each profile keeps its own history.
- Resume downloaded comics after reconnecting. If two devices disagree about a reading position, Archivist protects the newer save.
- Turn pages and zoom in streamed comics. Reopening a CBR or CBT can reuse its page list.
- View mobile and browser activity in My stats. The browser reader can retry an interrupted save while the book stays open.

## 0.10.0-qa.146

- Confirm an eligible match once to add it to Library and leave Needs review. If a file needs attention, Assist shows why.
- Compare book results from available catalogues, choose a recording cover with a book match and preview available Metron artwork.
- See source issues separately from story matches. GCD and Metron can continue independently.
- Atlas can fill missing genre and year from verified matches, including earlier ones. File details and manual choices take priority.
- GCD sign-in can use the account allowance when local guest lookups are exhausted. Provider pauses still apply.

## 0.10.0-qa.145

- Owners and editors can open the menu on a Library cover to use **Archivist Assist**, **Enter ID**, **Edit details** or **Change cover**.
- Preview a book by ISBN or ASIN, or a comic issue by Grand Comics Database or Metron ID. Check the result before saving.
- Assist puts matching titles before alternatives. Audiobook cover results show the recording language and prefer the language in your files.
- Cover changes recheck editing rights before saving. Comic metadata writes stop if an image is empty.
- The comic reader recognises ZIP, RAR and TAR archives even when the comic extension is wrong. It can also read GIF pages and image names that start with a slash.
- **Identify & populate** retries after a temporary database lock. A delayed refresh keeps the completed result visible. If a request cannot start, Archivist tells you when to try again.

## 0.10.0-qa.144

- In the updated Android app, the server reader opens with a single set of controls. Tap the page to show or hide them.
- Audiobook cover searches keep known narrator credits when looking for other results. Missing covers and unverified alternate recordings get another check. Your selections and media files stay unchanged.

## 0.10.0-qa.143

- **Find match** opens audiobook covers first for audio titles. Search by title and optionally narrow by author or narrator. You can pick a cover for a specific recording, including one with an ASIN.
- Missing recording covers from earlier searches get another check automatically. If the narrator is unavailable, Shelf and Library can use another audiobook edition of the same work. Your recording details and files stay unchanged.
- The player keeps its separate book jacket. Comics no longer inherit a book lookup's jacket.

## 0.10.0-qa.142

- Existing members can sign in on Android and in the browser before a Home Assistant administrator sets a separate owner key. The direct sign-in screen now explains where owners can set their key.
- Shelf and Library use square audiobook artwork. Now uses a portrait book jacket.
- Identify & populate can look for recording art by title, author and available narrator details when an ASIN is missing. Choose between ambiguous recordings in **Find match → Audiobook covers**. Saving a recording cover leaves book details and media files unchanged.

## 0.10.0-qa.141

- Atlas groups Sci-Fi spelling variants across formats and keeps Sci-Fi/Fantasy distinct. Library filters use the same groups.
- Search for comics by series alone in Find match. Issue and publisher are optional. Choose a specific result before saving.
- Scan library can recover unreadable automatic titles, creators and genres from other file details. Uncertain identities return to review. The scan leaves media files unchanged.
- Vertical swipes scroll the fitted Atlas and comic pages. Manage and Admin keep the current position on refresh and open a new section at the top.
- PDFs can display a first-page preview when artwork is missing. Confirming a match reuses the jacket you previewed. Audiobook artwork still takes priority over catalogue jackets.

## 0.10.0-qa.140

- Find match is centred on Library and review cards. Folder icons load correctly in Home Assistant.
- Improved focus, spacing and controls across Manage, reading, playback and Admin on both desktop and mobile.
- Saved metadata checks now have a separate count from online catalogue searches. If a folder disconnects during verification, the server shows the delay and retries automatically.
- Corrected a queue issue that could leave a book waiting after a saved metadata check finished.

## 0.10.0-qa.139

- Scan library reads audiobook tags without walking through the audio samples in standard M4A and M4B files.
- New files of 1 MiB or more can appear while the server verifies saved Archivist metadata in the background. A count shows remaining checks. Existing user corrections take priority.
- Open Comic volumes from Manage > Bulk edit. The folder page now keeps Review books aligned with the folder picker.
- Improved small-screen spacing in Manage, Admin, Library and the reader.

## 0.10.0-qa.138

- Scan library skips unchanged file records and avoids unnecessary checks for missing metadata files on network shares.
- Scan progress shows when the server verifies larger files, saves the library, groups books and prepares identification.
- The first scan after a file repair still verifies each new companion against the media. Later scans reuse unchanged results.
- Removed the Import checked repairs button. Existing metadata and companion files still work.

## 0.10.0-qa.137

- Large libraries stay more responsive during identification. Interrupted scans protect existing records when a folder cannot be read.
- Improved recovery from interrupted metadata saves, duplicate jobs and late catalogue results.
- Improved navigation, narrow screens and error recovery in Manage, Library, Atlas and the reader.
- Restoring a database backup now signs out saved sessions. Your profile keys still work.

## 0.10.0-qa.136

- Identify & populate now checks file clues, saved comic matches and verified books automatically, including late catalogue results.
- Find match can use extra clues for uncertain works. The separate Deep Search step has been removed.
- Owners can preview and import a checked repair package separately.

## 0.10.0-qa.134

- Added optional Deep Search after Identify & populate. Preview related stories, issues, volumes, books and recordings together, or use Find match for an individual work.
- Only the owner can confirm and publish a selection. Queued searches continue. Deep Search leaves media files unchanged.
- Added local cover reading and opening-page checks for eligible documents. The installer now includes Poppler and English Tesseract data.

## 0.10.0-qa.133

- **Before upgrading** — Automatic identification now uses the existing server owner’s Metron connection. To opt out, disconnect Metron or turn off automatic identification before updating. Editors’ personal tokens remain manual.
- Metron checks eligible unresolved issues in libraries that already ran Identify & populate, including during a GCD pause. No rescan needed. Progress shows each catalogue separately.
- Preserve confirmed issues, manual edits, locks and saved review choices. Keep uncertain issues available for review.

## 0.10.0-qa.132

- Reserve one anonymous request for GCD sign-in so comic discovery cannot take the last slot. When GCD pauses sign-in, Connect shows the time and opens the form when it becomes available.
- Save issued tokens straight away. Pasted tokens still get checked. Existing tokens, request history and library data stay in place.

## 0.10.0-qa.131

- Sign in to Grand Comics Database from **Admin → Catalogue connections → Connect** inside Home Assistant, including on a trusted local HTTP connection. The token option remains available.
- Existing tokens, catalogue quotas and library data stay in place.

## 0.10.0-qa.130

- Connect Grand Comics Database with a one-time sign-in over HTTPS or paste a token. Existing connections keep working.
- Connect ISBNLab to check unresolved books and recordings by ISBN or ASIN during Identify & populate.
- Search for a comic with a personal Metron token, or paste a book DOI in Find match to use Crossref. Both searches require you to choose the result.
- Manage connections under **Admin → Catalogue connections**. Editors can connect Metron under **Manage → Catalogues**.

## 0.10.0-qa.129

- Under **Admin → Catalogue connections**, test, replace or remove a Grand Comics Database token. Check the server’s shared request allowance and when a pause ends. Anonymous access remains available.
- Under **Manage → Bulk edit → Comic volumes**, preview changes to up to 100 issues. Review numbering gaps and duplicates or reset an assignment without renaming files.
- Reuse catalogue pages across related comic issues. Keep distinct series runs apart, handle more specials and issue labels, and let pending retries share the queue.
- Improve multipart audiobook grouping and distinguish separate stories in one folder. Confirmed identities leave the review queue. Check publication holds separately.

## 0.10.0-qa.126

- Start a new server from Shelf. Select a folder, scan it and choose when to identify the books.
- Save confirmed details alongside files or in supported audiobook, ebook and comic formats. Existing folders remain database-only until an admin opts in.
- Keep a confirmed match through Archivist’s own file updates and flag files that change independently.
- Improve comic annual recognition and reuse verified series results across issues.
- Explore a wider Atlas with statistics below the stars. See personal progress in **My stats** and server health in **Admin → Overview**.
- Restore navigation icons on servers using the default security settings.

## 0.10.0-qa.125

- Finish local checks even when online matching has to wait. The folder is available again while outstanding catalogue lookups continue.
- Show how many works still need online lookup, how many will retry and when a comic catalogue pause can end.
- Keep using cached comic results during pauses and recover interrupted book lookups.
- Recover progress updates after a stalled browser request.

## 0.10.0-qa.124

- Manage opens on Folders for owners and Needs review for assigned editors. Each folder has a direct link to Scan & identify and to its review queue.
- Use Find match from Library or Needs review. Correct the search clues, compare results and confirm the right book or comic issue.
- Keep your place when you go back. Search and confirmation respect library access. Confirming a match updates the catalogue and keeps your original files intact.

## 0.10.0-qa.123

- Group multi-disc audiobooks more reliably and keep separate books and narrations apart. Manual groups take priority.
- Find comic issues from annuals, filenames and story labels. Reuse catalogue series results across issues and keep conflicting evidence in review.
- Check ISBNs against Open Library and supplement compatible records through Inventaire. Fill in missing genres, publication years and artwork where evidence allows.
- Show discovery progress and deferred lookups in reports. Keep confirmed comic publishers and issues together after a rescan.
- Explore genre constellations in Atlas. Search, zoom or select a star to open a book.
- Choose tracks, embedded chapters and playback speed in the audiobook player. Skip forward or back 15 seconds.

## 0.10.0-qa.122

- The reader and audiobook player keep the main navigation available. Use the back link to return to the page where you opened the title.
- Owners can download a discovery report for one library folder, including its file metadata, groups, identification outcomes and saved catalogue suggestions.
- Completed audiobooks restart from track one. A failed progress lookup no longer prevents playback. The server declares each audio format on playback and seek requests.
- Open **Review work** in **Manage → Needs review** to see catalogue suggestions for the selected book, audiobook or comic. Previously saved suggestions appear in the list.
- Comic lookups use the series and issue number. Publisher and year help distinguish runs. You can confirm an issue even when its exact printing is uncertain.
- Comic reviews and background identification share cached lookups and the Grand Comics Database request allowance.

## 0.10.0-qa.121

- The Home Assistant store now includes Archivist’s icon and logo.
- Owners can use **Add folder** from Library or Manage, including after a completed scan. The new folder is selected for scanning and population. Existing folders keep their books.
- Audiobook cards use the selected recording’s cover. Ebook editions retain their book jackets. When a recording has no usable artwork, the card says so.

## 0.10.0-qa.120

- Fixed database lock errors when identification, rescans and metadata updates run together. Rescanning a work already queued for identification also preserves the existing queue entry.
- Scan library and Identify & populate show progress using real file and work counts. Returning to Manage restores the selected library and its active job.
- Shelf, Library, Now, Atlas, Manage and Admin stay in the same places as you navigate. Management and administration tools appear inside their respective pages.

## 0.10.0-qa.119

- Open Manage, choose **Scan library**, then **Identify & populate**. Works with confident identities or reliable file details appear in Library. Uncertain identities go to Review.
- Shelf, Library, Now, Atlas, Manage and Admin have dedicated destinations. Now includes audiobook playback and access to ebook and comic readers.
- Comic lookup uses available series, issue, year and publisher clues. Editors can preview bulk changes within their assigned libraries.

## 0.10.0-qa.118

- Large libraries open faster, with the same publication and household visibility rules.
- Editors can review a possible comic issue and choose separately whether to use its catalogue publisher. Linked printings are labelled when the exact printing is unknown.
- Server comic lookups share series results and respect catalogue delays.

## 0.10.0-qa.117

Shows source scan and publication counts on the owner Library and provides a direct path to review and publish books.

## 0.10.0-qa.116

Home Assistant QA candidate for amd64 and aarch64, distributed as a separately published multi-architecture image. See the app documentation for setup and backup guidance.
