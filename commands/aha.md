---
name: aha
description: Run the AHA (Aligned Human–AI) pipeline on a fuzzy task — ask-me → align-me → critique-this → optimize-prompt → handoff packet.
---

Use the `aha` skill to run the Aligned Human–AI alignment pipeline.

Follow the five phases with their strict STOP gates exactly as defined in the `aha` skill: ask-me, align-me, critique-this, optimize-prompt, then the AHA handoff packet. Do not skip phases unless the user says abort. Do not run more than one phase per message where a STOP gate applies.

Task:
$ARGUMENTS
