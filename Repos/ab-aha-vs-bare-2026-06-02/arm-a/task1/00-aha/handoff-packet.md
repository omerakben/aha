# Handoff packet — Pomodoro timer

## What the agent will build

A single `.html` file: a Pomodoro timer with 25-minute work sessions, 5-minute short breaks, and 15-minute long breaks (auto-triggered after every 4 completed work sessions). All code is inlined; the file opens in any modern browser with no server or build step. Controls are Start/Pause, Reset, and mute toggle. A large SVG ring shows the countdown. Completed-session count and timer state persist to `localStorage` with wall-clock drift correction on reload.

## What you need to supply

One thing: the output file path where the agent should write the `.html` file. Everything else is fully specified in `executable-prompt.md`.

Example: `/Users/you/Desktop/pomodoro.html`

## Decisions already made (do not re-ask)

- Vanilla JS only — no frameworks, no CDN
- Audio via `AudioContext` (three 440 Hz beeps), no external file
- Dark theme: `#1a1a2e` background, `#00d4aa` accent
- Wall-clock drift fix: `pomo_saved_at` timestamp written on every tick, elapsed time subtracted on reload
- Timer does not auto-start after a reload — user sees a Start/Resume button
- Reset restores current phase duration; it does not clear session count or change phase type
- "Reset sessions" control (with `window.confirm`) available separately

## What was changed from the original ask (AHA delta)

The original ask said "persist the completed-session count (and current state if reasonable)." Two issues were found during critique and merged:

1. AudioContext suspension: browsers block audio until a user gesture. The prompt now requires lazy AudioContext creation on first button click and an `audioCtx.resume()` await before every tone.
2. Wall-clock drift on reload: naively restoring `remainingSeconds` gives wrong time if the tab was closed mid-session. The prompt now requires saving `pomo_saved_at` (epoch ms) on every tick and computing elapsed time at load, advancing phases as needed before rendering.

Both fixes are in `executable-prompt.md` under "State persistence" and "Audio."

## Files in this packet

| File | Purpose |
|---|---|
| `ledger.md` | Alignment ledger — restate, decisions, assumptions, unknowns, confidence |
| `critique.md` | Premortem findings — 3 strengths, 3 failures, merged H-severity fixes |
| `executable-prompt.md` | Standalone prompt the build agent runs cold |
| `handoff-packet.md` | This file |

## AHA delta line

AHA added 2 H-severity fixes (AudioContext gesture block, localStorage wall-clock drift) and 1 M-severity clarification (reset phase behavior) that were absent from the original ask. The executable prompt is fully self-contained and requires only the output file path to run.
