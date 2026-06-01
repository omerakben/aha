# Slash commands in this kit

Six skills. After `install.sh`, type `/` in Cursor or Claude and pick the skill (or attach from the list).

| Command | Folder | Use |
|---------|--------|-----|
| `/aha` | `aha/` | **Start here.** Full five-phase pipeline |
| `/ask-me` | `ask-me/` | Phase 1 only — clarifying questions |
| `/align-me` | `align-me/` | Phase 2 only — restate and status |
| `/critique-this` | `critique-this/` | Phase 3 only — critique the aligned brief |
| `/optimize-prompt` | `optimize-prompt/` | Phase 4 only — rewrite as standalone prompt |
| `/debrief` | `debrief/` | Post-run only — compare packet prediction vs. reality |

## Default flow

Invoke `/aha` once. It delegates to the four phase skills. Use individual commands only to debug a stuck phase or resume mid-pipeline.

`/debrief` runs after the agent has executed — it is not part of the main pipeline. Use it when the run is done and you want to capture what was different from the plan before closing the ticket.

## Example

```
/aha

Task: Build an agent that summarizes support tickets before escalation.
```

Answer questions when asked. Reply **continue** after phase 3. Save the AHA handoff packet from phase 5. After execution, run `/debrief` with the packet and what actually happened.

## On disk

```
skills/<name>/SKILL.md  →  ~/.cursor/skills/<name>/SKILL.md
                        →  ~/.claude/skills/<name>/SKILL.md
```

The `name` in each `SKILL.md` frontmatter must match the folder name so Cursor and Claude register the slash command.
