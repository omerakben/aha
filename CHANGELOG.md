# AHA changelog

One line per real use or fix. Newest first.

## 2026-06-01

- v0.5 public release: open-sourced as AHA (Aligned Human–AI). Renamed the orchestrator skill and workflow to `aha`, removed internal-only references and infra paths, added an MIT license.
- Packaged as a Claude Code plugin (`.claude-plugin/plugin.json`, `marketplace.json`, `/aha` command) alongside the Cursor `install.sh`.

## 2026-05-26

- v0.4 added `debrief` skill: post-execution retrospective that closes the alignment loop (what matched, what broke, root causes, one change for next run).
- `install.sh` now installs to both `~/.cursor/skills` and `~/.claude/skills` (Claude Code / Cowork support).
- `SLASH-COMMANDS.md` updated to list six skills and clarify debrief runs after execution, not during the pipeline.
- v0.3 lean kit: five skills only (removed test, dry-run, decompose, plan-before-code, handoff-doc bundles).
- v0.2 standalone folder: all skills under `skills/<name>/`, slash index at `skills/SLASH-COMMANDS.md`, single `install.sh`.
- v0.1 shipped: five-phase pipeline, 800-word packet cap.
- Pilot verify: install.sh idempotent; STOP gates in orchestrator SKILL.
