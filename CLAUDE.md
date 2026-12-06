# AGENTS.md — guidance for AI coding agents

This file tells an AI agent everything it needs to work on Resume Studio.
`CLAUDE.md` in this repo has the same content; edit this file and copy it over.

## What this is

Resume Studio is a free, public resume builder at https://resume.tatinc.us.
It runs entirely in the visitor's browser: no accounts, no database, nothing
uploaded, no tracking. Launch-ready quality; never describe it as a
prototype, MVP, or demo.

## Layout

- `index.html` — the resume editor. One self-contained file (HTML + CSS + JS,
  no frameworks, no build step).
- `playbook.html` — the career guide. One self-contained file.
- Brand assets at the repo root (`favicon.svg`, `favicon.ico`, `apple-touch-icon.png`, `icon-*.png`, `site.webmanifest`, `og-image.png`) are shipped by the build script. Their sources are in `brand/`: the logo is the four crop marks plus two text lines (one in pencil blue) on the green desk tile; `brand/og-card.html` renders the 1200×630 share card from a real render of a fictional sample (`brand/sheet-sample.png`). Re-render with Chromium after changing them.
- `scripts/build-public.sh` — copies the two pages into `dist/` and refuses
  to build if private-looking data appears. The deploy uploads only `dist/`.
- `.github/workflows/deploy.yml` — deploys `dist/` to Cloudflare Pages on
  push to `main`, but only once the repo is public (gated).

## Conventions

- Samples (`BUILTIN_PRESETS` in `index.html`): each one-page sample fills its
  page (about 93–98%), and the two-page sample fills both pages. No sample may
  look three-quarters full.
- Changing a sample: first add the fingerprints of the current, shipped samples
  to `OLD_SAMPLE_HASHES`. That list is how a visitor's untouched saved samples
  get swapped for the new version. Give any custom section (`extras`) a fixed
  `id`, or its fingerprint changes on every load.
- The page-end label (`.page-end span`) must never cover resume text. It is a
  vertical tab in the paper's left margin.

- Spell it "resume", never "résumé". The word "free" is allowed on this site.
- Keep both pages single, self-contained HTML files: no npm packages, no
  frameworks, no build step. CDN libraries load only when needed (pdf.js,
  mammoth, docx — see THIRD_PARTY_NOTICES.md).
- No analytics, trackers, or new third-party calls. If you add one, update
  THIRD_PARTY_NOTICES.md and say why in your report.
- Match the approved look: light paper, green desk, Atkinson Hyperlegible UI
  font.

## The fictional-examples rule (hard)

Every example, sample, preset, test, screenshot, and issue must be invented.
Never use a real person's name, email, employer, town, or career details.
`scripts/build-public.sh` enforces this with a private-pattern guard
(`.private-guard` file, gitignored, plus the `PRIVATE_GUARD_PATTERNS`
environment variable). Keep the shipped sample check generic; never commit
real patterns to the script.

## How to test

1. `./scripts/build-public.sh` must exit 0 with `dist/ ready`.
2. Serve `dist/` (`python3 -m http.server`) and click through the change in a
   real browser; check the console for errors.
3. Print/PDF changes: print to PDF, check page count, kept-together headings,
   and no browser header/footer (URL, date) on the resume.
4. Word changes: open the `.docx`, or unzip it and inspect
   `word/document.xml` for order, sizes, and keep flags.
5. Phone changes: 390×844 viewport, no sideways scroll, tappable buttons.
