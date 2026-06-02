# Premortem critique

Draft critiqued: the aligned brief from ledger.md (single-file Pomodoro timer with Web Audio, localStorage persistence, SVG ring countdown, dark polished UI).

---

## What this gets right

1. The delivery format is unambiguous: "one `.html` file with all CSS and JS inlined — no CDN links, no external fonts" removes every dependency question a build agent would otherwise need to ask.
2. The session count persistence rule is concrete: "Persist `completedSessions`, `currentPhase`, and `remainingSeconds` to `localStorage` on every tick" gives the agent an exact write strategy, not a vague "save it somehow."
3. The audio spec names the implementation path: "`AudioContext.createOscillator()` — 440 Hz sine wave at ~0.3 gain, ~0.8 s duration" so the agent cannot reach for a `<audio src>` tag or an npm package.

---

## Where this fails

### 1. AudioContext is blocked on first user gesture in all modern browsers (H)

The brief specifies playing a tone "at session end" but does not require the AudioContext to be created or resumed inside a user-gesture handler. Browsers block AudioContext creation (or leave it in `suspended` state) until the user interacts with the page. If the timer auto-starts from a restored localStorage state, the very first tone will be silenced and the browser console will log an uncaught rejection.

Fix: add an explicit rule — "Create the AudioContext lazily, on the first user click on any button. Before playing any tone call `audioCtx.resume()` and await the promise."

Severity: H

### 2. localStorage restore can resurrect a phantom running timer (H)

The brief says "save phase and remaining seconds so reloading mid-session resumes." But if the tab closed while the timer was running, there is no way to know whether 10 seconds or 10 minutes have elapsed since the save. Restoring `remainingSeconds` directly would show a time that is wrong by the gap, and auto-resuming the timer would silently skip break triggers. The brief has no rule for handling elapsed wall-clock time.

Fix: add the rule — "On page load, if a saved `lastSavedAt` timestamp exists, compute elapsed wall-clock seconds since that timestamp, subtract from `remainingSeconds`, clamp to zero, and advance phase if the result is negative. Do not auto-start the timer on load; show a 'Resume' button."

Severity: H

### 3. The reset behavior is ambiguous for the in-progress session (M)

The brief says "reset clears current phase timer back to its starting duration and stops the clock." It does not state whether pressing reset during a break resets the break or resets the entire sequence back to a work session. An agent will have to guess. If it resets to work always, a user who accidentally hits reset during a break gets dropped out of their rhythm unexpectedly.

Fix: state "Reset returns the current phase to its starting duration without changing the phase type. A separate 'Restart' button (or long-press) returns to work-phase 1 if that behavior is wanted; it is not required here."

Severity: M

---

## The single change with the highest leverage

Merge the wall-clock drift rule into the brief. The localStorage restore is the only piece of behavior that can silently corrupt the timer state in a way the user cannot see or recover from. If `remainingSeconds` is restored naively, a user who closes the tab for 20 minutes during a work session will reopen to a timer showing 15 minutes remaining, skip the break they were owed, and accumulate incorrect session counts. The AudioContext gesture problem is also real, but a muted tone is merely annoying; a wrong session count is a data integrity failure. Adding the `lastSavedAt` timestamp and the elapsed-time correction at load takes fewer than 10 lines of JavaScript and closes both the drift problem and the auto-start problem at once.

---

## Fixes merged into brief_v2

The following High-severity findings are merged directly into the executable brief (brief_v2):

- **H1 (AudioContext gesture block)**: added rule — create AudioContext lazily on first button click; call `audioCtx.resume()` and await before every tone play.
- **H2 (localStorage wall-clock drift)**: added rule — save `lastSavedAt` timestamp on every localStorage write; on page load, compute elapsed seconds since `lastSavedAt`, subtract from `remainingSeconds`, clamp to zero, advance phases as needed if the result is negative; do not auto-start on load, show a Resume button instead.

Medium finding M3 (reset phase ambiguity) is carried into the brief as a clarifying constraint: reset returns the current phase to its full starting duration without switching phase type.
