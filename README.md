# AHA — Aligned Human–AI

A prompting kit that turns a fuzzy agentic ask into a cold-runnable agent prompt plus a short, human-readable scope. Six skills for Cursor and Claude Code, one orchestrator, one workflow guide.

## What it does

You describe a task in one paragraph. AHA runs five phases with strict stop gates:

1. **ask-me** — 3–5 ranked clarifying questions, each one where two answers lead to two different actions.
2. **align-me** — restates the task, surfaces assumptions and open questions, reports confidence and status.
3. **critique-this** — adversarial pass on the aligned brief: strengths, failures with fixes, the single highest-leverage change.
4. **optimize-prompt** — rewrites the brief as a standalone prompt a context-free agent can run.
5. **handoff packet** — one document under 800 words: scope, context to paste, the agent prompt, an inputs checklist, run steps, risks.

A sixth skill, **debrief**, runs after execution to compare the packet against what actually happened and name one change for the next run.

## Pipeline

```
ask-me → align-me → critique-this → optimize-prompt → AHA handoff packet
                                                              ↓
                                                  [run agent] → debrief
```

## Install

### Claude Code plugin

```
/plugin marketplace add omerakben/aha
/plugin install aha@aha
```

### Cursor (or manual)

```bash
git clone https://github.com/omerakben/aha.git
cd aha
chmod +x install.sh
./install.sh
```

`install.sh` copies the six skills into `~/.cursor/skills/` and `~/.claude/skills/`. It does not delete skills already present from an older install.

## Daily use

```
/aha

Task: <one paragraph, fuzzy is fine>
```

Answer the phase 1 questions. If align-me reports blocked, answer the open questions and ask it to re-run phase 2. Reply **continue** after the critique. Copy the final packet into your ticket or a new agent chat. After the executing agent finishes, run `/debrief` with the packet and what actually happened.

## Layout

```
aha/
├── .claude-plugin/
│   ├── plugin.json
│   └── marketplace.json
├── commands/
│   └── aha.md             → /aha
├── skills/
│   ├── aha/               → /aha  (orchestrator)
│   ├── ask-me/            → /ask-me
│   ├── align-me/          → /align-me
│   ├── critique-this/     → /critique-this
│   ├── optimize-prompt/   → /optimize-prompt
│   ├── debrief/           → /debrief
│   └── SLASH-COMMANDS.md
├── workflows/
│   └── aha.md
├── docs/
│   ├── orchestrator.md
│   └── reference-packet-sketch.md
├── install.sh
├── CHANGELOG.md
└── LICENSE
```

Slash commands: [skills/SLASH-COMMANDS.md](skills/SLASH-COMMANDS.md)

Workflow steps: [workflows/aha.md](workflows/aha.md)

## Account boundary

The skills use placeholders only (`[SPECIFY: ...]`). They carry no secrets, and they instruct the agent not to invent tenant secrets, internal repo URLs, or tool names.

## Maintaining

Edit `skills/<name>/SKILL.md`, then re-run `./install.sh` or bump the plugin version in `.claude-plugin/plugin.json`. Share the update.

Notes: [CHANGELOG.md](CHANGELOG.md)

## License

MIT. See [LICENSE](LICENSE).
