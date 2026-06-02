# BUILD NOTES

## What was built

A single-file tip and bill splitter web app (`index.html`). The page takes three inputs — bill amount, tip percentage, and number of people — and outputs the tip amount, total bill, and per-person share in real time as the user types.

Features included:
- Five common tip presets (10%, 15%, 18%, 20%, 25%) rendered as toggle buttons; the active preset highlights in green.
- A free-entry numeric field for custom tip percentages; typing a value that matches a preset re-highlights that button automatically.
- Inline validation messages for invalid bill, tip, or people inputs.
- All calculations update on every keystroke — no submit button needed.
- Zero external dependencies. No network calls at build time or run time.

## How to open

Open `index.html` directly in any modern browser:

```
open index.html          # macOS
start index.html         # Windows
xdg-open index.html      # Linux
```

Or drag the file into a browser tab. Works fully offline.

## Known gaps

- No currency selector (USD only, hardcoded `$` symbol).
- No rounding-difference reconciliation (e.g. unequal cents when splitting odd amounts).
- No "custom split" mode where people pay different fractions.
- No history or save state between sessions.
