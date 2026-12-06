name: Bug report
description: Tell us what went wrong
title: "Fix: "
labels: [bug]
body:
  - type: textarea
    id: what
    attributes:
      label: What happened?
      description: What did you do, and what went wrong?
      placeholder: I clicked Download, chose Word, and…
    validations:
      required: true
  - type: textarea
    id: expected
    attributes:
      label: What did you expect?
      description: What should have happened instead?
    validations:
      required: true
  - type: input
    id: browser
    attributes:
      label: Browser and device
      description: For example: Chrome on a MacBook, Safari on an iPhone.
      placeholder: Chrome 131 on Windows 11
    validations:
      required: true
  - type: textarea
    id: details
    attributes:
      label: Anything else?
      description: Please use invented details only — never paste a real person's resume, name, or contact info into an issue.
