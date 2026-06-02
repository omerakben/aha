# Critique (premortem)

Input: aligned brief from ledger.md.

## What this gets right

1. The rounding contract is explicit: "largest remainder method — assign extra cents one at a time to the first N people until the total matches" removes any ambiguity about what "exact" means.
2. The offline constraint is tight: "no external dependencies, no CDN links, inline CSS and JS" is a checkable binary condition rather than vague guidance.
3. The preset-to-field binding decision is clear: "preset buttons write into the custom tip field; the custom field remains editable" tells the agent exactly which UI state to build without leaving it to guess.

## Where this fails

1. The brief says "calculations run on every keystroke once all three fields are valid numbers" but does not define what counts as valid for the bill field — negative numbers, zero, and non-numeric strings are all possible inputs. Fix: add explicit validation rules: bill must be > 0 and parseable as a finite positive number; number of people must be a positive integer ≥ 1; tip percentage must be ≥ 0 and finite. Severity: H.

2. The brief does not specify what the output area shows when there is exactly one person — the per-person line would equal the total, which may look redundant or confusing. Fix: state whether the per-person line is hidden or still displayed when people = 1, and whether "each person pays" label changes to "you pay" in that case. Severity: M (a missing display rule the agent will resolve arbitrarily).

3. The brief does not specify maximum input values, which lets an agent produce visually broken output for astronomically large bills. Fix: cap the bill field at a reasonable maximum (e.g., 999,999.99) and the people field at a reasonable maximum (e.g., 100), showing an inline error if the cap is exceeded. Severity: M.

## The single change with the highest leverage

Merge the validation rules from weakness 1 directly into the brief as a numbered list with explicit pass/fail conditions per field. The rounding logic is already precise, but a single unvalidated field (bill = -5, tip = -10, people = 0) will produce nonsense output that makes the whole app look broken. Adding four concrete validation conditions — bill > 0 and finite, tip ≥ 0 and finite, people is a positive integer, all three fields non-empty — gives the build agent a checklist to implement rather than a vague "polished" signal to interpret.

---

## Merged brief (brief_v2)

Build a single self-contained HTML file that takes a bill amount, a tip percentage (set via clickable preset buttons at 15/18/20/25% or a custom numeric input), and a number of people, then displays the tip amount, the full total, and the per-person share. The per-person amounts must sum to the exact total with no rounding error — any remainder cent is distributed using the largest remainder method (compute floor for each person, then assign one extra cent to each of the first N people until the sum matches). The file has no external dependencies, no CDN links, and works fully offline with inline CSS and JS.

Validation rules (all three inputs must pass before any output is shown):
- Bill: must be a finite number greater than 0 and no greater than 999,999.99.
- Tip percentage: must be a finite number ≥ 0. Negative tip is invalid.
- Number of people: must be a positive integer between 1 and 100 inclusive.
- If any input fails validation, show an inline error message adjacent to the offending field and clear the output area.

Display rules:
- When people = 1, show the per-person line but label it "You pay" instead of "Per person."
- When people > 1, label the line "Each person pays" and show the per-person amount (note that amounts may differ by $0.01 between people due to remainder distribution; display only the base per-person amount unless showing a breakdown is requested — it is not requested here, so show the single rounded-down amount).
- The four preset buttons (15/18/20/25%) write the value into the custom tip field; the custom field remains editable.
- Calculations run live on every input event once all three fields pass validation.
- Style: modern vanilla CSS, responsive single-column layout, clean sans-serif font stack, no external fonts, no build step.
