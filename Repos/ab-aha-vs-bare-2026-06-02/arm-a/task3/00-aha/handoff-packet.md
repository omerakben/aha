# Handoff packet

## What the build agent must produce

One `.html` file: a tip and bill splitter that runs fully offline in a browser. The file takes a bill amount, a tip percentage (with 15/18/20/25% preset buttons), and a number of people, then displays the tip amount, total, and per-person share. Per-person amounts reconcile exactly using the largest remainder method.

## Key constraints (non-negotiable)

- Single file, no external URLs, no CDN, no build step.
- Validation rejects: bill ≤ 0 or > 999,999.99; tip < 0; people outside 1–100 or non-integer.
- Rounding: largest remainder method in cents — floor each share, then distribute one extra cent to the first N people equal to the remainder.
- When people = 1, the per-person label reads "You pay."
- All CSS and JS inline. No `eval`, no `innerHTML` for user values.

## Decisions made during alignment

- Preset buttons write into the tip field; the field stays editable for custom values.
- The highlighted preset state clears when the user types a value that does not match any preset.
- Output displays the base (floor) per-person amount, not a per-person breakdown.
- Style uses system font stack and CSS custom properties — no external fonts.

## Acceptance checks (10 total)

See the executable prompt for the full list. The two arithmetic checks are:

- bill=20, tip=20%, people=3 → tip=$4.00, total=$24.00, each=$8.00
- bill=10, tip=15%, people=3 → tip=$1.50, total=$11.50, each=$3.83

## AHA delta

align→critique merged 1 High fix (field validation rules) and 2 Medium fixes (people=1 label, input caps) directly into brief_v2. No blockers remain. The optimized prompt adds a 10-point acceptance checklist and a worked-example sketch that were absent from the original ask.

---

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
