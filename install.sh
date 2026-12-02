#!/usr/bin/env bash
# Link the skills in ./skills into the folders each agent reads.
#
# Usage:
#   ./install.sh                              global, Claude Code + Antigravity
#   ./install.sh --agents claude,antigravity,opencode
#   ./install.sh --project                    link into the current project
#   ./install.sh --uninstall                  remove only the links this script made
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills"
MODE="global"
ACTION="install"
AGENTS="claude,antigravity"

while [ $# -gt 0 ]; do
  case "$1" in
    --project)   MODE="project" ;;
    --uninstall) ACTION="uninstall" ;;
    --agents)    AGENTS="${2:?--agents needs a value}"; shift ;;
    -h|--help)   sed -n '2,8p' "$0"; exit 0 ;;
    *) echo "Unknown option: $1" >&2; exit 1 ;;
  esac
  shift
done

[ -d "$SRC" ] || { echo "skills/ folder not found at $SRC" >&2; exit 1; }

target_for() {
  local base
  if [ "$MODE" = "global" ]; then
    case "$1" in
      claude)      echo "$HOME/.claude/skills" ;;
      antigravity) echo "$HOME/.gemini/config/skills" ;;
      opencode)    echo "$HOME/.config/opencode/skills" ;;
      *) return 1 ;;
    esac
  else
    base="$PWD"
    case "$1" in
      claude)      echo "$base/.claude/skills" ;;
      antigravity) echo "$base/.agents/skills" ;;
      opencode)    echo "$base/.opencode/skills" ;;
      *) return 1 ;;
    esac
  fi
}

install_to() {
  local dest="$1" skill name
  mkdir -p "$dest"
  for skill in "$SRC"/*/; do
    skill="${skill%/}"
    name="$(basename "$skill")"
    [ -f "$skill/SKILL.md" ] || continue
    if [ -e "$dest/$name" ] && [ ! -L "$dest/$name" ]; then
      echo "  skip $name (a real folder already exists)"
      continue
    fi
    ln -sfn "$skill" "$dest/$name"
    echo "  linked $name"
  done
}

uninstall_from() {
  local dest="$1" link
  [ -d "$dest" ] || return 0
  for link in "$dest"/*; do
    if [ -L "$link" ] && [[ "$(readlink "$link")" == "$SRC"/* ]]; then
      rm "$link"
      echo "  removed $(basename "$link")"
    fi
  done
}

IFS=',' read -ra LIST <<< "$AGENTS"
for agent in "${LIST[@]}"; do
  if ! dest="$(target_for "$agent")"; then
    echo "Unknown agent: $agent (use claude, antigravity, opencode)" >&2
    exit 1
  fi
  echo "[$agent] $dest"
  if [ "$ACTION" = "install" ]; then install_to "$dest"; else uninstall_from "$dest"; fi
done

echo "Done. Restart your agent session so it re-detects the skills."