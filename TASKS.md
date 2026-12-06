# TASKS — Resume Studio

State of the work. Stable rules live in `AGENTS.md` / `CLAUDE.md`.

## Open
- [ ] When a sample changes again, add the current sample fingerprints to `OLD_SAMPLE_HASHES` first (see AGENTS.md).

## Status
**Finished (Ken 2026-12-06).** Parked: no planned work. Reopen only when Ken asks.

## Session Log (newest on top)

### 2026-12-06 · "Career guide" button, project finished
- The top bar button now says "Career guide" (no "Free"), and so do its tooltip, screen-reader label and tour step. The README line was left unchanged.
- Ken: the project is finished and parked for now.

### 2026-12-06 · Dark mode toggle
- Sun/moon button in the top bar (next to "?"). On phones (560 px and narrower) it's "Dark mode / Light mode" in the ••• menu instead.
- It follows the device setting until the visitor picks one. The choice is saved in this browser (`rs_theme_v1`) and applied before the page draws.
  The career guide uses the same choice. The resume page itself stays white.

### 2026-12-06 · Full-page samples, two-page sample, page-end line
- The five resume samples now fill their page (93–98%). Each prints on 1 page.
- New sample: "Healthcare: Director of Nursing (two pages)". It fills 96% of two pages and prints on 2.
- The End of page line could fall below the paper. The sheet now grows on screen so the line stays on it.
  A row that won't fit on page 1 is shown starting page 2, matching print.
- The page-end label is a vertical tab in the left margin, so it never covers text
  (checked on desktop, 390/320 px phones and at 0.3 in margins).
- Returning visitors: new samples get added to their list. Untouched saved samples are swapped for the
  current version, matched against `OLD_SAMPLE_HASHES`. Edited samples and their own resumes are kept.
- README screenshot retaken in light mode with the current sample (the old one was dark mode).
  The app follows the device's light/dark setting; there's no toggle.
- Commits: cae9c80, 9fcb0e5, 40c8bb5, b54c54f, 0f322bb. All deployed to resume.tatinc.us.
