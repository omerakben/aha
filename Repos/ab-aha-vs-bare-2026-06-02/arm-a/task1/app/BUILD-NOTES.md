# Build notes — Pomodoro timer

## What was built

A single self-contained `index.html` Pomodoro timer with no external dependencies. All CSS and JavaScript are inlined. The file works by opening it directly in any modern browser (Chrome 120+, Firefox, Safari) with no server required.

## How to open

```
open /Users/ozzy-mac/Projects/aha/Repos/ab-aha-vs-bare-2026-06-02/arm-a/task1/app/index.html
```

Or drag the file into any desktop browser window.

## Feature summary

- 8-phase cycle: Work × 4, Short break × 3, Long break × 1 (indices 0-7, cycling)
- Start/Pause toggle, Reset (same phase, full duration, no session-count change)
- SVG ring depletes in sync with remaining time; accent color for work, purple for breaks
- Session counter persisted to `localStorage` (`pomo_sessions`)
- "Reset sessions" button with `window.confirm` guard
- Full state written on every tick: `pomo_sessions`, `pomo_phase`, `pomo_phase_index`, `pomo_remaining`, `pomo_running`, `pomo_saved_at`, `pomo_muted`
- On load: elapsed wall-clock time subtracted, phases advanced automatically, never auto-starts
- Web Audio API beep (440 Hz sine, 0.3 gain, 0.25 s × 3, 0.15 s gap) on phase transition
- `AudioContext` created lazily on first button click; `audioCtx.resume()` awaited before every tone
- Mute toggle persisted to `pomo_muted`
- Four cycle-indicator dots below the ring showing progress through the 4-work-session cycle
- Responsive from 320 px wide to full desktop; no horizontal scroll

## Acceptance check mapping

| Check | Implementation |
|---|---|
| Single .html, no external refs | Verified — no CDN, no `<script src>`, no `<link href>` |
| AudioContext inside click handler | `initAudio()` called only in button click handlers |
| `audioCtx.resume()` awaited before play | `await audioCtx.resume()` inside `playTone()` |
| Load reads `pomo_saved_at` and subtracts elapsed | `load()` function, elapsed computed from `Date.now() - savedAt` |
| No auto-start on load | `running = false` unconditionally set in `load()` |
| SVG ring depletes in sync | `strokeDashoffset = CIRCUMFERENCE * (1 - fraction)` updated every tick |
| 4 work sessions → 15-minute long break | PHASES[7] is `long_break` with `duration: 15 * 60` |
| Mute stops tone and persists | `if (muted) return` in `playTone()`; saved to `pomo_muted` |
| Reset returns current phase to full duration | `remaining = phaseDuration(phaseIndex)`, phase unchanged |
| No horizontal scroll at 320 px | `overflow-x: hidden` on body; `flex-wrap: wrap` on controls |

## Known gaps

- The `pomo_phase` string key is stored alongside `pomo_phase_index`. On load, `pomo_phase_index` is the source of truth for restoring state; `pomo_phase` is written for human readability. If only `pomo_phase` exists (from a different implementation), the timer falls back to index 0 (Work). This matches the prompt's schema example which stores the phase key as a string, but the worked example does not show `pomo_phase_index`; the extra key is harmless and forward-compatible.
- `window.webkitAudioContext` fallback is included for older Safari; no other polyfills are provided.
- The page title stays "Pomodoro" and does not update to show remaining time in the browser tab (not required by the prompt).
