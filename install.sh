#!/usr/bin/env bash
# Install the AHA (Aligned Human–AI) prompting kit into ~/.cursor/skills and ~/.claude/skills.
# Claude Code users can instead install the plugin:
#   /plugin marketplace add omerakben/aha
#   /plugin install aha@aha
set -euo pipefail

KIT_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILLS_SRC="${KIT_DIR}/skills"
WORKFLOW_SRC="${KIT_DIR}/workflows/aha.md"

CURSOR_SKILLS_DIR="${HOME}/.cursor/skills"
CLAUDE_SKILLS_DIR="${HOME}/.claude/skills"

install_one() {
  local target_dir="$1"
  local name="$2"
  local src_dir="${SKILLS_SRC}/${name}"
  local src_skill="${src_dir}/SKILL.md"
  if [[ ! -f "${src_skill}" ]]; then
    echo "skip: missing ${src_skill}" >&2
    return 0
  fi
  mkdir -p "${target_dir}/${name}"
  cp -R "${src_dir}/." "${target_dir}/${name}/"
}

install_to() {
  local target_dir="$1"
  local label="$2"
  local workflows_dir="${target_dir}/workflows"

  if [[ ! -d "${target_dir}" ]]; then
    mkdir -p "${target_dir}"
    echo "created ${target_dir}"
  fi

  echo "Installing to ${label} (${target_dir})"
  for skill_dir in "${SKILLS_SRC}"/*/; do
    [[ -d "${skill_dir}" ]] || continue
    local name
    name="$(basename "${skill_dir}")"
    install_one "${target_dir}" "${name}"
    echo "  installed: /${name}"
  done

  if [[ -f "${WORKFLOW_SRC}" ]]; then
    mkdir -p "${workflows_dir}"
    cp "${WORKFLOW_SRC}" "${workflows_dir}/aha.md"
    echo "  installed: workflow aha"
  fi
  echo ""
}

echo "Installing from ${KIT_DIR}"
echo ""

install_to "${CURSOR_SKILLS_DIR}" "Cursor"
install_to "${CLAUDE_SKILLS_DIR}" "Claude (Cowork / Claude Code)"

cat <<EOF
Done.

Cursor skills:  ${CURSOR_SKILLS_DIR}
Claude skills:  ${CLAUDE_SKILLS_DIR}

Start here in Cursor or Claude:
  /aha

  Task: <your fuzzy agentic ask>

Slash commands: see ${KIT_DIR}/skills/SLASH-COMMANDS.md
Workflow: ${CURSOR_SKILLS_DIR}/workflows/aha.md

EOF
