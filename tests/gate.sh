#!/usr/bin/env bash
# Dev-only gate. Not shipped by install.sh. Run: bash tests/gate.sh
set -uo pipefail
fail=0

# 1. Internal-naming leakage. Allow the SP-ECI-FY false positive only.
leak=$(grep -rniE 'onestream|\beci\b|ozzyakben|eci-work-ozzy|sync-prompt-kit' \
  skills README.md workflows docs/orchestrator.md docs/reference-packet-sketch.md \
  site/index.html 2>/dev/null | grep -viE 'SP-ECI-FY|\[SPECIFY' || true)
if [ -n "$leak" ]; then echo "LEAK:"; echo "$leak"; fail=1; fi

# 2. Banned words in skill bodies (case-insensitive, whole word where it matters).
#    Exclude the voice-block declaration lines, which legitimately name the banned words.
banned='delve|tapestry|vibrant|pivotal|crucial|intricate|testament|meticulous|garner|bolstered|fostering|showcase|interplay|groundbreaking|renowned'
bw=$(grep -rniE "\\b($banned)\\b" skills 2>/dev/null | grep -viE 'banned words|banned phrases' || true)
if [ -n "$bw" ]; then echo "BANNED WORDS:"; echo "$bw"; fail=1; fi

# 3. Single advertised command: only one top-level commands/ file (aha.md).
extra_cmds=$(ls commands 2>/dev/null | grep -v '^aha.md$' || true)
if [ -n "$extra_cmds" ]; then echo "UNEXPECTED COMMANDS: $extra_cmds"; fail=1; fi

[ "$fail" -eq 0 ] && echo "GATE PASS" || { echo "GATE FAIL"; exit 1; }
