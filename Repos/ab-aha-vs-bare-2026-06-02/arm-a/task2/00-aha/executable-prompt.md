# Executable prompt

## Rewritten prompt

You are a front-end engineer delivering a finished, production-quality artefact to a non-technical user who will open it by double-clicking a file. Write a single self-contained `index.html` file that implements a to-do list app. No build step, no external dependencies, no CDN calls. All CSS is in a `<style>` block; all JavaScript is in a `<script>` block at the bottom of `<body>`. The file must work correctly when opened via `file://` in Chrome, Firefox, or Safari (current versions).

### Functional requirements

- Add a task: a text input and an "Add" button at the top of the page. Pressing Enter or clicking Add submits the task. If the trimmed input is empty, do nothing (no alert, no error message).
- Each task has: text, a done/not-done state, and a stable UUID generated at creation time.
- Mark complete: clicking a checkbox (or the task text) toggles the done state.
- Delete: each task row has a delete button that removes the task permanently (no undo).
- Filter tabs: three tabs labeled "All", "Active", "Completed". Clicking a tab shows only matching tasks. The active filter tab is highlighted. Filter state resets to "All" on page reload.
- Persistence: on every change (add, toggle, delete), serialize the full task array (text + done) as JSON to `localStorage` under the key `"tasks"`. On page load, read that key and restore the list before rendering. If the key is missing or unparseable, start with an empty list.

### Visual requirements

- Clean modern styling, no frameworks, hand-written CSS.
- Completed tasks display with strikethrough text and 0.5 opacity. The checkbox is checked.
- Active filter tab is visually distinct (different background or underline) from inactive tabs.
- Responsive: usable at 320 px wide and at 1200 px wide without horizontal scroll.
- Color scheme is up to you; contrast must meet WCAG AA (4.5:1 minimum for text).

### Constraints

- One file only: `index.html`.
- No `<link>` or `<script src>` tags that reference external URLs.
- No framework (React, Vue, Alpine, jQuery, etc.).
- No `eval()`, `innerHTML` used with unsanitized user input, or `document.write`.
- `innerHTML` is allowed only on static template strings or escaped content.

### Output schema

Return the complete `index.html` file contents, starting with `<!DOCTYPE html>` and ending with `</html>`. No prose before or after the file. No code fences.

### Worked example (sketch only — not the full output)

```
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>To-do</title>
  <style>
    /* ... */
    .task.done { text-decoration: line-through; opacity: 0.5; }
    .filter-btn.active { background: #4f46e5; color: #fff; }
  </style>
</head>
<body>
  <div id="app">
    <div id="input-row">
      <input id="task-input" type="text" placeholder="New task…">
      <button id="add-btn">Add</button>
    </div>
    <div id="filters">
      <button class="filter-btn active" data-filter="all">All</button>
      <button class="filter-btn" data-filter="active">Active</button>
      <button class="filter-btn" data-filter="completed">Completed</button>
    </div>
    <ul id="task-list"></ul>
  </div>
  <script>
    // tasks = [{id, text, done}, ...]
    // load from localStorage, render, wire events
  </script>
</body>
</html>
```

### Eval rubric

Validation checks (satisfy all before returning the file):

1. The file parses as valid HTML5 (no unclosed tags, no duplicate IDs).
2. Adding a task and reloading the page restores that task with the same text and done state.
3. Marking a task done then reloading shows it as done (strikethrough + 0.5 opacity).
4. Deleting a task and reloading confirms it is gone.
5. Submitting an empty or whitespace-only input does not add a task and does not show an alert.
6. Enter key in the input field submits, identical to clicking Add.
7. The "Completed" filter shows only done tasks; "Active" shows only not-done tasks; "All" shows both.
8. No external URL appears in any `<link>`, `<script src>`, or `@import`.
9. No unsanitized user text is passed directly to `innerHTML`.
10. The layout renders without horizontal scroll at 320 px viewport width.

Done-when tests:

- Open the file in a browser, add three tasks, mark one done, reload — all three tasks are present, the done task is strikethrough + dimmed.
- Click "Completed" — only the done task is visible.
- Click "Active" — the two undone tasks are visible.
- Delete one task, reload — two tasks remain.

Stop conditions:

- Do not proceed if you cannot write a single self-contained file (no build tool, no external imports).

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

## Inputs the agent needs

- None. All requirements are self-contained in this prompt. The agent writes `index.html` from scratch.

## What changed and why

1. Added explicit Enter-key and empty-input rules: the aligned brief left both as unknowns; closing them prevents two separate agent decision points that produce inconsistent UX across runs.
2. Added concrete visual spec for completed tasks (strikethrough + 0.5 opacity, checkbox checked): "clear visual states" in the original answers was too vague for a zero-context agent to reproduce consistently.
3. Added eval rubric with 10 checkable conditions and done-when tests: the original task had no acceptance criteria, so the agent had no way to verify correctness before returning the file.
