# Slash commands in this kit

Six skills. After `install.sh`, type `/` in Cursor or Claude and pick the skill.

| Command | Folder | Use |
|---------|--------|-----|
| `/aha` | `aha/` | Start here. All-in-one full cycle, memory, resume, debrief, and rule promotion |
| `/ask-me` | `ask-me/` | Quick check: typed clarifying questions |
| `/align-me` | `align-me/` | Quick check: alignment ledger and execution status |
| `/critique-this` | `critique-this/` | Quick check: premortem critique of a draft, prompt, or plan |
| `/optimize-prompt` | `optimize-prompt/` | Quick check: standalone prompt rewrite with eval rubric |
| `/debrief` | `debrief/` | Quick check: post-run packet versus reality review |

## Default flow

Invoke `/aha` for a handoff-worthy task. It runs ask, align, critique, optimize, and handoff; it also reads `.aha/state.yaml` when present.

Use the standalone commands when you only need one step. `/aha` can also redirect to them when the ask is clearly small.

## Memory behavior

`/aha` stores session memory in `.aha/state.yaml` when the user allows it. The file tracks open sessions, STOP gates, handoff contracts, return packets, proposed rules, and reusable patterns.

Promotion is explicit. Proposed rules only reach `AGENTS.md`, `CLAUDE.md`, or another configured instruction surface after user approval.

## Example

```
/aha

Task: Build an agent that summarizes support tickets before escalation.
```

Answer typed questions. Reply `continue` after the premortem STOP gate. Hand the packet to the executing agent. Paste the returned `return_packet` into `/aha` for debrief.

## On disk

```
skills/<name>/  ->  ~/.cursor/skills/<name>/
                 ->  ~/.claude/skills/<name>/
```

The `name` in each `SKILL.md` frontmatter must match the folder name so Cursor and Claude register the slash command.
