# Alignment ledger

## Restate

Build a single self-contained HTML file that takes a bill amount, a tip percentage (set via clickable preset buttons at 15/18/20/25% or a custom numeric input), and a number of people, then displays the tip amount, the full total, and the per-person share. The per-person amounts must sum to the exact total with no rounding error — any remainder cent gets distributed so the math closes. The file has no external dependencies, no CDN links, and works fully offline with inline CSS and JS.

## Decisions

- The four preset buttons (15/18/20/25%) write into the custom tip field; the custom field remains editable so any percentage is valid.
- Per-person remainder distribution uses the standard "largest remainder" method: compute floor for each person, then assign extra cents one at a time to the first N people until the total matches.
- Output shows three values: tip amount, total (bill + tip), and per-person amount. If the number of people is greater than one, show each person's share (which may differ by $0.01 from the others).
- Inputs default to empty; calculations run on every keystroke once all three fields are valid numbers.
- No build step, no bundler, no framework. One `.html` file.

## Assumptions

- Currency is USD with two decimal places. Evidence: "bill amount" and cent-level rounding imply a two-decimal currency. Would change if: a non-dollar or no-decimal currency is needed.
- The tip percentage field accepts integers and decimals (e.g., 18.5%). Evidence: answer 2 says "custom override allowed." Would change if: only whole-number percentages are permitted.
- The number of people is a positive integer (minimum 1). Evidence: "number of people" implies whole persons. Would change if: fractional splits (e.g., half-shares) are required.
- "Polished but framework-free" means modern CSS custom properties, flexbox/grid layout, and a readable sans-serif font stack — no external font imports. Evidence: answer 4 says "clean modern vanilla CSS." Would change if: a specific font or color palette is required.
- Validation should show user-friendly inline errors or disable the output area when inputs are invalid, rather than silently showing NaN. Evidence: "polished" implies usable edge-case handling. Would change if: a stricter or more lenient error model is wanted.

## Unknowns

- No unknowns. All five ask-phase questions are answered and the constraints are fully specified.

## Confidence

high. All inputs are specified: file format, feature set, rounding rule, style approach, and offline requirement.

## Status

ready-to-execute
