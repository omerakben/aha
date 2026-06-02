# AHA changelog

One line per real use or fix. Newest first.

## 1.0.0 — 2026-06-02

- `/aha` is now the single door for the full alignment cycle: ask, align, critique, optimize, handoff, debrief, and rule promotion.
- Added private `.aha/state.yaml` memory for sessions, STOP gates, handoff contracts, return packets, proposed rules, and reusable patterns.
- Upgraded standalone skills while keeping them available for quick checks: typed questions, alignment ledger, premortem critique, eval rubric, and return-packet-aware debrief.
- Added agent-to-agent handoff contracts with mandatory `return_packet` YAML.
- Added safe self-evolution: debriefs propose rules, and promotion shows target file, exact patch, source, and rollback before any write.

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
