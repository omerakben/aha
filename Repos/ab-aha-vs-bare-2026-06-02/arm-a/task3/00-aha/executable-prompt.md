# Executable prompt — tip and bill splitter

## Role and audience

You are a frontend developer writing a single self-contained HTML file. The output is for an end user who opens the file directly in a browser with no server. No build tool, no framework, no package manager is involved.

## Task

Build a tip and bill splitter web app as one `.html` file. The file must be fully offline-capable — no external URLs, no CDN links, no web fonts. Inline all CSS and JavaScript.

## Inputs the user provides in the UI

- Bill amount (decimal number)
- Tip percentage (decimal number, set via preset buttons or typed manually)
- Number of people (positive integer)

## Preset tip buttons

Render four clickable buttons labeled 15%, 18%, 20%, and 25%. Clicking a button writes that integer into the tip percentage input field. The tip field stays editable so the user can type any custom value.

## Outputs displayed

Display three computed values once all inputs pass validation:

1. Tip amount (dollar value of the tip alone)
2. Total (bill + tip)
3. Per-person amount — when people = 1, label it "You pay"; when people > 1, label it "Each person pays"

Recalculate on every input event.

## Rounding rule (exact reconciliation)

Compute the total in cents (integer). Divide by the number of people. Each person gets `floor(total_cents / people)` cents. Distribute the remainder: assign one extra cent to each of the first `(total_cents mod people)` people. The per-person amounts then sum exactly to the total. Display the base per-person amount (the floor value converted to dollars); do not show a per-person breakdown.

Example: bill = $20.00, tip = 20% ($4.00), total = $24.00, 3 people. Total cents = 2400. Floor = 800 cents = $8.00. Remainder = 0. Each person pays $8.00.

Example with remainder: bill = $10.00, tip = 15% ($1.50), total = $11.50, 3 people. Total cents = 1150. Floor = 383 cents. Remainder = 1. Two people pay $3.84, one pays $3.83. Display "Each person pays $3.83" (the base floor amount).

## Validation

Show an inline error adjacent to the field and clear the output area if any condition fails:

- Bill: finite number, greater than 0, no greater than 999999.99
- Tip percentage: finite number, 0 or greater
- Number of people: positive integer, 1 to 100 inclusive
- All three fields must be non-empty before any output appears

## Visual style

- Single-column responsive layout, readable on mobile and desktop
- Clean modern vanilla CSS using custom properties for colors and spacing
- System sans-serif font stack (no external font imports)
- Preset buttons styled as a group of toggle-like chips; the most recently selected preset is visually highlighted
- Output values displayed prominently (larger font size than inputs)
- No frameworks, no CSS resets from CDN

## Constraints

- One `.html` file only. All CSS in a `<style>` block, all JS in a `<script>` block.
- No `import`, no `require`, no module bundler references.
- No calls to external URLs at any point (no fetch, no script src pointing to a CDN).
- Do not use `eval` or `innerHTML` to render user-typed values.
- The file must open and function in Chrome, Firefox, and Safari with no errors in the browser console.

## Output schema

Produce exactly one artifact: the complete `.html` file content. Start with `<!DOCTYPE html>` and end with `</html>`. Do not wrap it in a code fence in your response — output the raw file content directly, ready to save and open.

## Worked example (expected structure sketch)

```
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Tip Splitter</title>
  <style>
    /* custom properties, layout, input styles, button group, output section */
  </style>
</head>
<body>
  <!-- bill input, tip preset buttons, tip custom input, people input -->
  <!-- output: tip amount, total, per-person -->
  <script>
    // validation, calculation, DOM update on input events
  </script>
</body>
</html>
```

## Acceptance checks

Before finishing, verify each condition:

1. Opening the file in a browser with no network access shows the full UI with no console errors.
2. Entering bill=20, tip=20%, people=3 shows tip=$4.00, total=$24.00, each person pays=$8.00.
3. Entering bill=10, tip=15%, people=3 shows tip=$1.50, total=$11.50, each person pays=$3.83.
4. Clicking the 18% preset button sets the tip field to 18.
5. Entering people=0 shows a validation error on the people field and clears the output.
6. Entering bill=-5 shows a validation error on the bill field and clears the output.
7. Entering people=1 shows "You pay" instead of "Each person pays."
8. Entering a custom tip of 18.5 (not matching any preset) leaves all preset buttons un-highlighted.
9. The page layout is usable at 375px viewport width with no horizontal scroll.
10. There are no external URL references anywhere in the file source.

---
When you finish, your final message MUST include this block, filled in:

```yaml
return_packet:
  status: complete | partial | conflicting
  # 'missing' is set by the debrief, not the agent
  summary: <one line>
  files_changed: []
  commands_run: []
  acceptance_check_results: []   # per acceptance check: pass | fail | unknown + where to verify
  evidence: <link/path/log>
  blockers: []
  recommended_memory_updates: []
```
---
