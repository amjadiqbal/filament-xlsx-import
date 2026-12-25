# Art concept: XLSX Import

- **Job:** lets Filament's own import button take an Excel (or .ods) workbook, pick the right sheet, and hand its rows
  to the Importer you already have.
- **Concept family:** object. Continuous green-bar fan-fold paper, the data-processing printout with sprocket holes
  down the margins, printed with the plugin's real demo rows from `catalog.xlsx` (sheet "2026 catalog", built by
  `~/filament-test-apps/xlsx-import/make-catalog.php`). The workbook's sheet tabs hang under the form: "Read me",
  "2026 catalog" (picked) and "Internal costs" crossed out, because hidden sheets are skipped. The nameless BAD-1 row
  is struck through in red pen with "no name, so 1 row failed", which is what the plugin really reports for it.
  Labelled "demo data · test app".
- **Directory image:** the same printout next to a real 2x capture of the import modal (Laravel 13.49, Filament 5.12.7,
  XLSX Import v1.0.2 from Packagist) with that workbook uploaded: sheet picked, columns guessed.
- **1200×300 strips** (`banner-1200x300-*.png`, for the amjad.com.pk banner slot): the same printout recomposed as
  a narrow strip, wordmark left, three real rows with the struck one right, sheet tabs under it.
- **Icon:** the printout reduced: a tilted sheet of continuous-form paper on an ink-teal tile, sprocket holes and
  perforations down both margins, green bars, one bar in red (the failed row). Reads as a printout at 32 px.
- **Type:** Archivo (OFL) at 125% width for the wordmark and tagline, Martian Mono (OFL) for the printed rows, Caveat
  (OFL) for the hand notes. Font files and licences in `fonts/`.
- **Palette:** desk #E3E9ED (dark banner #0D1820), paper #FBFCFA, green bar #D5EEDD, ink #13222B, teal pen #0B4F6C,
  red pen #FF3864 (strokes and text only). Brown scan passes on every image.
- **Human touch:** the form is fed in crooked and runs off both edges, the red strike overshoots the row, two margin
  notes are written by hand, and the hidden sheet's tab is crossed out.
- **Differs from Timekeeper and Document Signing:** a continuous strip running off the frame instead of a single card
  or contract, Archivo instead of Big Shoulders or Newsreader, Martian Mono instead of DM Mono or Plex, ink teal and
  hot red instead of signal green or pen blue and yellow.
- **Rebuild:** `zsh art/src/render.sh` (set PLAYWRIGHT_CORE to any playwright-core install). The modal captures come
  from `~/filament-test-apps/xlsx-import/capture.cjs` against the test app on port 8197.
