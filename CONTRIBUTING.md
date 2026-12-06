# Contributing to Resume Studio

Thanks for helping out. This project is intentionally small: two self-contained HTML files, no build step, no frameworks.

## How to run it

```
python3 -m http.server
```

then open http://127.0.0.1:8000. You can also open `index.html` straight from disk for most work.

## How to test a change

1. Build the public folder: `./scripts/build-public.sh` — it must print `dist/ ready` and exit 0.
2. Serve `dist/` and click through what you changed (import, editing, download, print) in a real browser.
3. For print/PDF changes: print to PDF from the browser and check the result is one page (or two, if the two-page limit is on), headings stay with their content, and no browser header or footer (URL, date) appears on the resume.
4. For Word export changes: open the `.docx` and check section order, fonts, and sizes; or unzip it and inspect `word/document.xml`.
5. For phone changes: set the viewport to 390×844 and check there is no sideways scrolling and every button is tappable.

## Code style

- Single-file pages: keep each page one self-contained HTML file. No npm packages, no frameworks, no build tools.
- Spell it "resume", never "résumé".
- No trackers, no analytics, no third-party calls beyond what is already there (Google Fonts and the three CDN libraries in `THIRD_PARTY_NOTICES.md`). If you add a dependency, say why in the pull request and update `THIRD_PARTY_NOTICES.md`.
- Match the existing look: light paper, green desk, Atkinson Hyperlegible UI font.

## The fictional-examples rule

Every example, sample, preset, test file, and screenshot must be invented. Never use a real person's name, email, employer, town, or career details — not even your own. If your change adds sample content, use clearly made-up people and companies. The build guard (`scripts/build-public.sh`) checks for private-looking data; keep it passing.

## How to open a pull request

1. Fork the repo and make a focused branch, one change per pull request.
2. Test it as described above and say what you checked in the pull request description.
3. Open the pull request against `main` using the provided template. A maintainer will review it; please keep the discussion in the pull request so everyone can follow along.
