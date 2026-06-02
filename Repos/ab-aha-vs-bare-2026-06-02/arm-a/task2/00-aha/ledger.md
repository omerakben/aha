# Alignment ledger

## Restate

Build a single HTML file — no build step, no framework — that lets users add tasks, mark them done, and delete them. Three filter tabs (All, Active, Completed) control which tasks are visible. All task data, including text and completion state, is serialized to `localStorage` and restored on every page load. The file opens directly from `file://` in any modern browser.

## Decisions

- Use `localStorage` with a JSON-serialized array as the persistence layer; no IndexedDB, no cookies.
- Filter state (which tab is active) is NOT persisted across reloads — it resets to "All" on load; the answers only asked for task text and done-status persistence.
- Each task gets a stable UUID generated at creation time so delete and toggle operations target the right item without relying on array index.
- CSS is embedded in a `<style>` block in the same file; no external stylesheet.
- No dependency on any CDN resource; the file must work fully offline.

## Assumptions

- Target browsers are current desktop Chrome/Firefox/Safari. Evidence: "opened directly in a browser" with no IE mention. Would change if: IE11 or older mobile browser support is required.
- "Polished but framework-free" means hand-written CSS with clear active/completed visual differentiation, not a minimal unstyled list. Evidence: answer 3. Would change if: a specific design system or CSS reset is named.
- Deleted tasks are gone; no undo / trash. Evidence: answers do not mention undo. Would change if: soft-delete or undo is requested.
- The task text input accepts free-form text; no character limit is specified. Evidence: none given. Would change if: a max length is required.
- "Single self-contained page" means exactly one `.html` file with all JS and CSS inline. Evidence: the task statement plus answer 1. Would change if: separate JS/CSS files are acceptable.

## Unknowns

- Maximum number of tasks expected (localStorage has a ~5 MB cap per origin; at normal task lengths this is thousands of tasks, but no guidance given).
- Whether pressing Enter in the input field should submit the task (common UX convention; safe to implement but not stated).
- Whether empty-string task submission should be silently blocked or surfaced with a validation message.

## Confidence

high. Basis: all four decision-driving questions were answered and the feature set is fully specified.

## Status

ready-to-execute
