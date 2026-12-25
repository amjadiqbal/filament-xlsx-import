# Art concept: XLSX Import

- **Job:** lets Filament's own import button take an Excel (or .ods) workbook, pick the right sheet, and hand its rows
  to the Importer you already have.
- **Concept family:** object. An open ledger book. Its thumb-index tabs on the fore-edge are the workbook's sheets:
  "Read me", "2026 catalog" (the open one, inked) and "Internal costs" (crossed out, because hidden sheets are skipped).
  The ruled spread carries the plugin's real demo rows from `catalog.xlsx` (sheet "2026 catalog", built by
  `~/filament-test-apps/xlsx-import/make-catalog.php`), with the columns split across the gutter as in a real ledger.
  The nameless BAD-1 row is struck through in red ink with a pencil note "no name, so 1 row failed", which is what the
  plugin really reports for it. Labelled "demo data · test app".
- **Directory image:** the same ledger next to a real 2x capture of the import modal (Laravel 13.49, Filament 5.12.7,
  XLSX Import v1.0.2 from Packagist) with that workbook uploaded: sheet picked, columns guessed.
- **1200×300 strips** (`banner-1200x300-*.png`, for the amjad.com.pk banner slot): the same spread, recomposed narrow.
- **Icon:** the ledger reduced: black cloth cover with a ruled label, white page block, three thumb-index tabs
  (white, blue for the open sheet, dashed for the hidden one). Reads as a tabbed ledger at 32 px.
- **Type:** Mona Sans (OFL, GitHub) at 125% width for the wordmark and tagline, Martian Mono (OFL) for the entries,
  Reenie Beanie (OFL) for the pencil notes. Font files and licences in `fonts/`.
- **Palette:** lemon ground #F5EC45 (hue 57, so black edges and shadows on it go olive, never brown; dark banner ground
  #191D27), black cloth binding #1B1D23, cool page #FBFBF8, blue rules #9BB7E8, red double rule and correction #F0304A
  (strokes only, always on the page), ink #121212, blue pencil #2F5BEA as a small accent only (notes and the open tab,
  kept away from Document Signing's large pen-blue areas). Brown scan passes on every image, and on the icon over white
  and over #0D1117.
- **Human touch:** the book lies crooked and runs off the frame, the red correction overshoots its row and steps at
  the gutter, two pencil notes are written in the margins, and the hidden sheet's tab is crossed out.
- **Kept clear of the other Filament plugins' art** (research/art-refresh-2026-12/CONCEPTS.md): no green-bar or
  fan-fold paper (Record PDF), no card file (CRM Sync), no time card (Timekeeper), no sign-here tab (Document
  Signing); none of the taken display faces or palettes.
- **Rebuild:** `zsh art/src/render.sh` (set PLAYWRIGHT_CORE to any playwright-core install). The modal captures come
  from `~/filament-test-apps/xlsx-import/capture.cjs` against the test app on port 8197.
