# Resume Studio

A free resume builder that runs entirely in your browser. Nothing is uploaded, there is no account, and there is no tracking.

Live site: https://resume.tatinc.us

## Privacy

Everything happens on your own device. Your resumes are stored only in your browser's local storage. Nothing you type or import ever leaves your computer. There are no accounts, no database, and no analytics. The only network requests the app makes are to load fonts and the three optional libraries listed in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md), and only when you use the feature that needs them (importing or exporting a file).

## Features

- Write with guided tools: turn rough notes into strong bullets, pick strong verbs, match a job posting
- Import an existing resume from PDF, Word, text, or a previous backup
- Four layouts, accent colors, typeface choices, and spacing controls
- Shrink to fit: squeeze to one page (or allow two) without breaking headings
- Final check before you download: sample contact details, over-length warnings
- Download as PDF (through your browser's print window, so the text stays selectable), Word, plain text, or Markdown
- A free career guide with job-search basics, built into the site
- Works on phones as well as desktops

## Run it locally

No build step, no dependencies to install. Either open the file directly:

```
open index.html
```

or serve the folder (recommended, so imports behave exactly like the live site):

```
python3 -m http.server
```

then visit http://127.0.0.1:8000.

## Project layout

Two self-contained HTML files, no build step, no frameworks, no npm packages:

- `index.html` — the resume editor (HTML, CSS, and JavaScript in one file)
- `playbook.html` — the career guide
- `scripts/build-public.sh` — copies the two pages into `dist/` and refuses to build if private-looking data appears; this is what deploys

Libraries (pdf.js, mammoth, docx) and fonts load from CDNs only when needed. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

![Resume Studio sample resume](docs/sample.png)

*Screenshot: a fictional sample resume in Resume Studio.*

## Contributing

All examples must be fictional — never use a real person's name, employer, or contact details in samples, tests, screenshots, or issues. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

MIT — see [LICENSE](LICENSE). Copyright (c) 2026 TAT Inc.
