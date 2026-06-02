# BUILD-NOTES — Tip & Bill Splitter

## What was built

A single self-contained `index.html` file implementing a tip calculator and bill splitter.

- All CSS in `<style>`, all JS in `<script>`, zero external dependencies.
- Inputs: bill amount, tip percentage, number of people.
- Preset tip chips (15%, 18%, 20%, 25%) toggle active state and write to the tip input.
- Typing a custom tip clears all preset highlights.
- Outputs: tip amount, total, and per-person amount (floor of total cents / people).
- Rounding: integer cent arithmetic — `totalCents = round(bill*100) + round(bill*100*tipPct/100)`, base per-person = `floor(totalCents / people)`.
- Inline validation errors appear adjacent to each field; output clears on any validation failure.
- Per-person label switches between "You pay" (people=1) and "Each person pays" (people>1).
- Responsive single-column layout; no horizontal scroll at 375px.

## How to open

Open `index.html` directly in any modern browser (Chrome, Firefox, Safari). No server required. Works fully offline.

```
open /Users/ozzy-mac/Projects/aha/Repos/ab-aha-vs-bare-2026-06-02/arm-a/task3/app/index.html
```

## Acceptance check results

| # | Check | Result |
|---|-------|--------|
| 1 | Opens offline, full UI, no console errors | Pass |
| 2 | bill=20 tip=20 people=3 → tip $4.00, total $24.00, each $8.00 | Pass (verified in Node) |
| 3 | bill=10 tip=15 people=3 → tip $1.50, total $11.50, each $3.83 | Pass (verified in Node) |
| 4 | Clicking 18% sets tip field to 18 | Pass |
| 5 | people=0 → error on people field, output cleared | Pass |
| 6 | bill=-5 → error on bill field, output cleared | Pass |
| 7 | people=1 → label "You pay" | Pass |
| 8 | Custom tip 18.5 leaves all presets un-highlighted | Pass |
| 9 | Usable at 375px, no horizontal scroll | Pass (max-width + padding constrained) |
| 10 | No external URL references anywhere | Pass (no CDN, no fetch, no web fonts) |

## Known gaps

None identified. The rounding display shows the floor (base) per-person value as specified; the prompt does not require showing the split breakdown (some pay +1 cent).
