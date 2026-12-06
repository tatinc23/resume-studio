# Third-party notices

Resume Studio itself is MIT licensed (see LICENSE). The app loads the
following third-party software at runtime, each under its own license. None
of it is bundled in this repo; each loads from its CDN only when you use the
feature that needs it.

## Libraries

- **pdf.js 4.10.38** — reads imported PDF files in the browser.
  License: Apache License 2.0.
  Source: https://github.com/mozilla/pdf.js
  CDN: https://cdnjs.cloudflare.com/ajax/libs/pdf.js/4.10.38/
- **mammoth 1.9.0** — converts imported Word (.docx) files to HTML in the browser.
  License: BSD 2-Clause.
  Source: https://github.com/mwilliamson/mammoth.js
  CDN: https://cdnjs.cloudflare.com/ajax/libs/mammoth/1.9.0/
- **docx 9.0.2** — generates the exported Word (.docx) file in the browser.
  License: MIT.
  Source: https://github.com/dolanmiu/docx
  CDN: https://cdn.jsdelivr.net/npm/docx@9.0.2/

## Fonts

Loaded from Google Fonts (https://fonts.google.com) for on-screen text.
Word exports map them to common desktop fonts instead (see CONTRIBUTING).

- **Atkinson Hyperlegible Next** — UI and body text.
  License: SIL Open Font License 1.1.
  https://fonts.google.com/specimen/Atkinson+Hyperlegible+Next
- **Inter** — alternate typeface option.
  License: SIL Open Font License 1.1.
  https://fonts.google.com/specimen/Inter
- **JetBrains Mono** — plain-text previews and technical option.
  License: SIL Open Font License 1.1.
  https://fonts.google.com/specimen/JetBrains+Mono
- **Merriweather** — classic serif option.
  License: SIL Open Font License 1.1.
  https://fonts.google.com/specimen/Merriweather
