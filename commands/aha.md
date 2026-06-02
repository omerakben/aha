---
name: aha
description: "AHA single door: run the full alignment cycle with private memory, or resume, debrief, or promote rules, for a fuzzy agentic ask."
---

Run the `aha` skill, the AHA single door. Follow its Instructions in `skills/aha/SKILL.md`: load `skills/aha/state-schema.md`, do a lightweight read of `.aha/state.yaml`, detect intent (new task, resume, debrief, or promote), then run the full cycle (ask, align, critique, optimize, handoff) with a write before every STOP gate, and end with the `AHA delta:` line. Run at most one phase per message where a STOP gate applies. Do not invent new commands: resume, debrief, and rule promotion are all handled inside this one command.

Task:
$ARGUMENTS
