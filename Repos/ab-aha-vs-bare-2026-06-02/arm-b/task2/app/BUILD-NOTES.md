# Build Notes

## What was built

A single-file to-do list web app (`index.html`). No external dependencies, no build step, no network calls.

Features:
- Add tasks via text input (Enter key or Add button)
- Mark tasks complete/active via a custom checkbox
- Delete individual tasks
- Filter by All / Active / Completed
- Persist tasks in `localStorage` so the list survives page reloads
- "Clear completed" button removes all done tasks at once
- Item count footer shows how many active tasks remain

## How to open

Open `index.html` directly in any modern browser (Chrome, Firefox, Safari, Edge). No server required.

```
open index.html          # macOS
start index.html         # Windows
xdg-open index.html      # Linux
```

## Security note

A hook flagged `innerHTML` usage. Both occurrences are safe:
- `list.innerHTML = ""` clears the container (no user data).
- All user-supplied text is written via `textContent`, never `innerHTML`.

## Known gaps

- No drag-to-reorder.
- No due dates or priority levels.
- No edit-in-place for existing tasks.
- `localStorage` is per-origin/browser; tasks do not sync across devices.
