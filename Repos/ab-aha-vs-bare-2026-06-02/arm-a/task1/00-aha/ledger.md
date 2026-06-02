# Alignment ledger

## Restate

Build a single self-contained HTML file that implements a Pomodoro timer with 25-minute work sessions, 5-minute short breaks, and 15-minute long breaks (triggered automatically after every 4 completed work sessions). The file opens directly in a browser with no server or build step required. Controls are start, pause, and reset; a large circular countdown display shows the remaining time; the completed-session count persists across reloads via localStorage, along with current timer state when reasonable. A short tone plays via Web Audio API at session end, with a mute toggle available. The visual style is dark background, polished, responsive, and centered.

## Decisions

- Use a single `<script>` block with vanilla JavaScript inside one `.html` file (no frameworks, no imports).
- Persist `completedSessions`, `currentPhase` (work/short-break/long-break), and `remainingSeconds` to `localStorage` on every tick and on phase transitions.
- Generate the tone with `AudioContext.createOscillator()` — a short 440 Hz sine wave at ~0.3 gain, ~0.8 s duration, no external audio file.
- Mute toggle stores its state in `localStorage` so the preference survives reloads.
- Render the countdown inside an SVG circle (stroke-dashoffset animation) to achieve the "circular display" requirement.
- Long break fires at session count 4, 8, 12, etc. (every 4th), not only at count 4.
- Reset clears current phase timer back to its starting duration and stops the clock; it does not wipe the completed-session count.
- A separate "Reset all" or "Clear history" button is not included unless implied (not implied); only the session counter persists, not a log.

## Assumptions

- "Single self-contained page" means one `.html` file with all CSS and JS inlined — no CDN links, no external fonts. Evidence: "no server, no build step." Would change if: external CDN links are acceptable.
- "Persist current state if reasonable" means save phase and remaining seconds so reloading mid-session resumes from approximately where it left off. Evidence: the answer to question 2 added "and current state if reasonable." Would change if: only the count needs to persist and mid-session resume is unwanted.
- The mute toggle is a UI button (e.g., a speaker icon that toggles), not a system setting. Evidence: "mute toggle" implies in-page control. Would change if: the OS volume is meant.
- "Responsive and centered" means the layout works on both a mobile viewport and a desktop browser without horizontal scrolling; the circular timer stays centered at all viewport widths. Evidence: the polished visual spec in answer 4. Would change if: only desktop is targeted.
- "Polished" implies smooth transitions on the progress ring and button hover states, not a design-system-level component library. Evidence: "dark background, large circular countdown display, styled buttons." Would change if: a specific design reference is provided.

## Unknowns

- Whether the notification tone should repeat (e.g., 3 beeps) or fire once. No answer given; defaulting to three short beeps separated by brief silence.
- Whether the completed-session count displayed on screen resets at any point (e.g., a new day). No answer given; defaulting to a manual "Reset sessions" link to avoid surprise data loss.
- Exact color palette beyond "dark background." Defaulting to near-black background (#1a1a2e), accent color teal/cyan (#00d4aa), and white text.

## Confidence

high. Every functional requirement is fully specified via the five Q&A answers; unknowns are stylistic or minor behavioral details that have clear defaults.

## Status

ready-to-execute
