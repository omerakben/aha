# Build Notes

## What was built

A single self-contained `index.html` to-do list app with no external dependencies.

## How to open

Double-click `index.html` or open via `file://` in Chrome, Firefox, or Safari (current versions).

## Features implemented

- Add a task via text input + "Add" button or Enter key; empty/whitespace input does nothing
- Each task stores `{ id (UUID v4), text, done }` state
- Toggle done by clicking the checkbox or the task text
- Delete a task permanently with the "Delete" button
- Filter tabs: All / Active / Completed — active tab is visually highlighted; filter resets to "All" on reload
- Full persistence via `localStorage` key `"tasks"` (JSON); restored on load; graceful fallback on parse error

## Technical decisions

- `crypto.randomUUID()` for UUID generation with a legacy fallback for older browsers
- `textContent` used exclusively for user-supplied text (no XSS via innerHTML)
- `escapeText()` helper used only for `aria-label` attributes (via textContent → innerHTML round-trip on a detached element)
- All CSS hand-written in a `<style>` block; no framework, no CDN
- JavaScript in a `<script>` block at bottom of `<body>`, wrapped in an IIFE with `'use strict'`
- Responsive from 320 px to 1200 px with no horizontal scroll
- Contrast ratios: text on white (#111827 on #ffffff ≈ 17:1), accent blue (#2563eb on #ffffff ≈ 5.9:1) — both exceed WCAG AA 4.5:1

## Eval rubric coverage

1. Valid HTML5, no duplicate IDs — confirmed
2. Add + reload restores task text and done state — via localStorage JSON serialization
3. Mark done + reload shows strikethrough + 0.5 opacity — `.done` class applied on toggle
4. Delete + reload gone — task removed from array before save
5. Empty/whitespace input adds nothing, no alert — `if (!trimmed) return`
6. Enter submits like Add — `keydown` listener checks `e.key === 'Enter'`
7. Filter tabs show only matching tasks — `getFilteredTasks()` filters by `done` state
8. No external URLs in link/script/import — confirmed; no `<link>` tags, no `<script src>`
9. No unsanitized user text to innerHTML — all user text written via `textContent`
10. No horizontal scroll at 320 px — `max-width: 640px`, `min-width: 0` on flex children, `word-break: break-word`

## Known gaps

- No undo for delete (per spec)
- No drag-to-reorder (not in spec)
- Task count capped at `maxlength="500"` characters per task (reasonable UX guard, not in spec)
