# aha — fuzzy ask → AHA handoff packet

**When:** You need human–AI alignment: clarified scope, critiqued brief, optimized agent prompt, and a packet a novice can run cold.  
**Time:** 15–25 minutes (includes user answer waits)  
**Stop when:** Phase 5 AHA handoff packet is complete and self-check passes

## Prerequisites

Install the kit. Either add it as a Claude Code plugin:

```
/plugin marketplace add omerakben/aha
/plugin install aha@aha
```

Or copy the folder and run the Cursor installer:

```bash
cd /path/to/aha
chmod +x install.sh
./install.sh
```

## Steps (same chat recommended)

### 0. Invoke once

```
/aha

Task: <your fuzzy agentic ask>
```

### 1. Phase 1 — ask-me

Agent asks 3–5 questions. **You answer.** Agent emits `Task v0` and `Q&A`. Agent stops.

### 2. Phase 2 — align-me

Agent restates and reports Status.

- **blocked-pending-answers** → answer open questions, ask agent to re-run phase 2
- **ready-to-execute** → agent emits `Aligned brief` and stops

### 3. Phase 3 — critique-this

Agent critiques the aligned brief (not prose). Review H-severity items. Reply **continue** when ready.

### 4–5. Phases 4–5

Agent runs optimize-prompt, then delivers the **AHA handoff packet** (800 words max).

### 6. Save the packet

Copy into ticket, doc, `HANDOFF.md`, or a new chat as the first message for the executing agent.

## Example

```
/aha

Task: Build an agent that summarizes support tickets before escalation.

→ answer ask-me questions (audience, output format, data source)

→ align-me returns ready-to-execute

→ review critique, reply continue

→ receive packet with Agent prompt + How to run this (novice)
```

## Do not

- Skip ask-me when the ask is still fuzzy
- Run align-me Phase 2 in this workflow (optimize-prompt owns the rewrite)
- Paste "see chat above" into the packet — context must be inline
- Expect code execution in this workflow — alignment and handoff only

## After the packet

Use the **Agent prompt** section in a new Cursor or Claude chat to execute. For implementation planning or code, use your normal dev workflow; the main pipeline stops at the handoff packet.

### 7. Post-run — debrief (optional, separate chat)

When the executing agent is done (success, failure, or partial):

```
/debrief

Packet: <paste handoff packet or Agent prompt section>
What happened: <what the agent produced, errors, where it got stuck>
```

Captures what matched the plan, what broke, root causes, and one concrete change for the next handoff. Not part of phases 1–5.

## Related

- This kit takes a fuzzy ask through align-me only; deliverable is the packet, not code
- Slash commands: `skills/SLASH-COMMANDS.md`
