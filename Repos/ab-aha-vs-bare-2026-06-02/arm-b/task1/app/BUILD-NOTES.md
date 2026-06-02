# BUILD-NOTES

## What was built

A single-file Pomodoro timer at `index.html`. Features:

- 25-minute work sessions and 5-minute break sessions
- Animated SVG ring countdown (red for work, green for break)
- Start / Pause / Resume / Reset controls
- Mode tabs to manually switch between Work and Break
- Session counter with tomato emoji icons (one per completed work session)
- Toast notification bar when a phase ends and auto-switches to the next phase
- Page title updates with the live countdown

## How to open

Open `index.html` directly in any modern browser (Chrome, Firefox, Safari, Edge). No server or build step required — fully offline.

## Known gaps

- No audio alert when a session ends (browser autoplay policy blocks it without user interaction; a future version could use the Web Audio API to generate a tone on the first user click).
- Session count is not persisted across page reloads (localStorage could be added trivially).
- No long-break support (every 4th session conventionally triggers a 15-minute break — omitted to match the prompt spec).
