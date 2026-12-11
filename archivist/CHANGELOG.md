# Changelog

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
