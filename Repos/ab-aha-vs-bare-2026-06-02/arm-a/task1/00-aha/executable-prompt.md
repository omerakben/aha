# Executable prompt — Pomodoro timer (single HTML file)

## Role and audience

You are a front-end engineer producing a finished, production-quality deliverable for an end user who will open it directly in a desktop or mobile browser. There is no reviewer between you and the user. The output is a single file that must work correctly on first open with zero setup.

---

## Task

Build a self-contained Pomodoro timer as a single `.html` file. All CSS and JavaScript must be inlined inside that file. No CDN links, no external fonts, no `<script src>`, no `<link href>` to any remote resource.

---

## Functional requirements

**Timer phases (in order, cycling)**

1. Work — 25 minutes
2. Short break — 5 minutes
3. Repeat steps 1–2 three more times (four work sessions total in one cycle)
4. Long break — 15 minutes (fires automatically after every 4th completed work session)
5. Return to step 1

**Controls**

- Start / Pause toggle (one button, label changes with state)
- Reset (returns the current phase to its full starting duration and stops the timer; does not change the phase type; does not clear the session count)

**Session counter**

- Display the number of completed work sessions.
- Persist the count to `localStorage` key `pomo_sessions`.
- Provide a visible "Reset sessions" link or small button that clears the count to zero after a confirmation (a `window.confirm` call is acceptable).

**State persistence**

- On every timer tick and on every phase transition, write to `localStorage`:
  - `pomo_sessions` (integer)
  - `pomo_phase` (string: `"work"` | `"short_break"` | `"long_break"`)
  - `pomo_remaining` (integer, seconds)
  - `pomo_running` (boolean)
  - `pomo_saved_at` (integer, `Date.now()` milliseconds)
- On page load:
  1. Read all five keys.
  2. If `pomo_saved_at` exists, compute `elapsed = Math.floor((Date.now() - pomo_saved_at) / 1000)`.
  3. Subtract `elapsed` from `pomo_remaining`.
  4. While `pomo_remaining <= 0`, advance to the next phase (apply full duration), increment `pomo_sessions` if the completed phase was a work session, and reduce the deficit accordingly. Clamp `pomo_remaining` to `>= 0` at the end.
  5. Restore `pomo_phase` and the corrected `pomo_remaining` into the display.
  6. Do NOT auto-start the timer. Show the Start button in its paused state regardless of the saved `pomo_running` value.

**Audio**

- On every phase transition, play a short notification tone using only the Web Audio API (`AudioContext`, no external file, no `<audio>` tag).
- Tone spec: 440 Hz sine oscillator, gain 0.3, duration 0.25 s, three beeps separated by 0.15 s silence.
- Create the `AudioContext` lazily on the first click of any button (not on page load). Before every tone, call `audioCtx.resume()` and await the resolved promise before connecting the oscillator.
- Provide a mute toggle button (speaker icon or text label). When muted, skip the tone. Persist mute state to `localStorage` key `pomo_muted` (boolean).

---

## Visual requirements

- Dark background: `#1a1a2e`
- Primary text: `#e0e0e0`
- Accent color: `#00d4aa`
- Large circular countdown display: an SVG circle (stroke-dashoffset) that depletes as time passes, diameter roughly 260–300 px on desktop, centered on the page.
- Time remaining rendered as `MM:SS` inside the circle in a font size >= 48 px.
- Phase label (e.g., "Work", "Short break", "Long break") displayed below the time inside or just below the circle.
- Styled buttons: rounded corners, hover state, transitions.
- Responsive: layout stays centered and readable from 320 px wide up to full desktop width.
- Session counter displayed below the controls: e.g., "Sessions completed: 3".

---

## Constraints

- One `.html` file. No other files are produced.
- No frameworks (React, Vue, Svelte, etc.). Vanilla JS and CSS only.
- No external resources of any kind (no Google Fonts, no icon libraries, no CDN scripts).
- No `eval`, no `innerHTML` assignment for user-controlled strings.
- The file must pass a basic sanity check: open in Chrome 120+, start the timer, let it run for 5 seconds, pause it, reload the page, and the counter and remaining time must reflect the saved state.

---

## Output schema

Produce exactly one file at the path supplied in the inputs section. The file structure must follow this order inside `<html>`:

1. `<!DOCTYPE html>` declaration
2. `<html lang="en">`
3. `<head>`: charset, viewport meta, title ("Pomodoro"), `<style>` block with all CSS
4. `<body>`: markup only (no inline styles beyond what is impractical to extract)
5. `<script>` block (one block, at the end of `<body>`) with all JavaScript

---

## Worked example — acceptable localStorage state after one completed work session

```json
{
  "pomo_sessions": "1",
  "pomo_phase": "short_break",
  "pomo_remaining": "298",
  "pomo_running": "true",
  "pomo_saved_at": "1717300000000",
  "pomo_muted": "false"
}
```

The SVG ring at this state shows a nearly-full arc (298 of 300 seconds remaining in the short break). The session counter reads "Sessions completed: 1".

---

## Inputs the agent needs

- Output file path: the absolute or relative path where the `.html` file should be written. (Supply alongside this prompt before the agent starts.)
- No other inputs are required. All behavior is fully specified above.

---

## Eval rubric

**Validation checks — the output must satisfy all of these:**

1. The file is a single `.html` document with no external resource references (`src=`, `href=`, `@import` pointing to any URL).
2. The AudioContext is created inside a click handler, not at the top level.
3. `audioCtx.resume()` is called and awaited before every oscillator play.
4. Page load reads `pomo_saved_at` and subtracts elapsed time from `pomo_remaining` before rendering.
5. The timer does not auto-start on load after a reload.
6. The SVG ring depletes visually in sync with the countdown.
7. After 4 work sessions, the next break is 15 minutes, not 5.
8. The mute toggle stops the tone from playing and the preference is saved to `localStorage`.
9. Reset returns the current phase to its full duration without clearing the session count.
10. The layout renders without horizontal scroll at 320 px viewport width.

**Done-when tests (observable in Chrome DevTools):**

- Open the file, click Start, wait 3 seconds, click Pause, reload the page. `pomo_remaining` in localStorage is within 4 seconds of the expected value; the displayed time matches.
- Complete a work session (manually set `pomo_remaining` to 1 in localStorage and reload). The phase advances to short break and `pomo_sessions` increments.
- Complete 4 work sessions (set `pomo_sessions` to 3 in localStorage, complete one more). The next break shows 15:00.
- Click the mute toggle, start a session, let it end. No tone plays.
- Click Reset during a short break. The timer shows 5:00, phase stays "Short break".

**Stop conditions:**

- Do not proceed if the output file path is missing.
- Do not add any external resource reference even if it would simplify implementation.
- Do not auto-start the timer on page load under any condition.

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
