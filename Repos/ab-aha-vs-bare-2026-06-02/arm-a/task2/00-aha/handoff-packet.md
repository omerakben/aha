# Handoff packet

## What the agent will build

A single `index.html` file: a to-do list app that runs in any modern browser from `file://`. Users add tasks, toggle them done, and delete them. Three filter tabs (All / Active / Completed) control the visible set. All task data persists across reloads via `localStorage`.

## Key decisions locked in this brief

- One file, fully offline. No CDN, no build step, no external URLs.
- `localStorage` key `"tasks"` holds a JSON array of `{id, text, done}` objects.
- Task IDs are UUIDs generated at creation; delete and toggle target by ID, not array index.
- Empty/whitespace input is silently blocked (no alert).
- Enter key and Add button are equivalent.
- Completed tasks render with strikethrough text + 0.5 opacity; their checkbox is visually checked.
- Filter state resets to "All" on reload (only task data is persisted, not UI state).

## What was left open (and why it is safe)

- Color scheme: not specified; the agent picks any scheme that meets WCAG AA contrast (4.5:1). The eval rubric enforces the contrast requirement.
- Exact layout beyond the 320 px responsive floor: the agent has design latitude, constrained by the responsive and contrast rules.

## Acceptance checklist for the reviewer

Run these checks on the delivered `index.html` before signing off:

1. Open the file via `file://` in Chrome or Firefox.
2. Add three tasks. Reload. All three are present with correct text.
3. Mark one task done. Reload. It shows strikethrough and dimmed.
4. Click "Completed" tab — only the done task is visible.
5. Click "Active" tab — the two undone tasks are visible.
6. Delete one task. Reload. Two tasks remain.
7. Submit an empty input (click Add or press Enter on a blank field). No task is added, no alert fires.
8. Press Enter in the input field with text — task is added.
9. Inspect the HTML source. No `<link href="http...">`, `<script src="http...">`, or `@import url(http...)`.
10. Resize the browser to 320 px wide. No horizontal scrollbar.

## AHA delta

- align → critique: 2 High gaps closed (empty-input guard, Enter-key submission), 1 Medium spec added (completed-task visual state).
- critique → optimize: all three fixes incorporated into the executable prompt; eval rubric added with 10 checkable conditions.
- Net: original 4-sentence fuzzy ask → fully specified single-file deliverable with acceptance criteria a reviewer can check in under 5 minutes.

---

```yaml
handoff_contract:
  task: "Single-file vanilla JS to-do app with localStorage persistence"
  deliverable: "index.html"
  constraints:
    - no external URLs (CDN, stylesheets, scripts)
    - no framework
    - no build step
    - file:// compatible
  acceptance_checks:
    - tasks persist across reload (text + done state)
    - empty input silently blocked
    - Enter key submits
    - filter tabs work (All / Active / Completed)
    - completed tasks: strikethrough + 0.5 opacity
    - responsive at 320px
    - no unsanitized innerHTML
  return_packet_required: true
  status: handed_off
```
