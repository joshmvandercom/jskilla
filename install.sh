#!/usr/bin/env bash
# Link every skill in this repo into Claude Code's personal skills folder,
# so they are available in every project and every Conductor workspace.
#
#   ./install.sh             link skills into ~/.claude/skills
#   ./install.sh uninstall   remove the links this script created
#   ./install.sh check       show which CLIs team-build can reach
#
# Set CLAUDE_SKILLS_DIR to install somewhere else.
set -euo pipefail

REPO="$(cd "$(dirname "$0")" && pwd -P)"
DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"

check() {
  echo "CLIs used by team-build:"
  for c in claude gemini agy grok codex; do
    if command -v "$c" >/dev/null 2>&1; then
      printf '  %-7s %s\n' "$c" "$(command -v "$c")"
    else
      printf '  %-7s not found\n' "$c"
    fi
  done
  echo "Gemini needs one of gemini or agy. Each CLI must also be signed in."
}

case "${1:-install}" in
  install)
    mkdir -p "$DEST"
    for dir in "$REPO"/skills/*/; do
      dir="${dir%/}"
      name="$(basename "$dir")"
      [ -f "$dir/SKILL.md" ] || continue
      target="$DEST/$name"
      if [ -L "$target" ]; then
        ln -sfn "$dir" "$target"
      elif [ -e "$target" ]; then
        echo "skipped $name: $target already exists and is not a link"
        continue
      else
        ln -s "$dir" "$target"
      fi
      echo "linked  $name -> $target"
    done
    echo
    check
    ;;
  uninstall)
    for dir in "$REPO"/skills/*/; do
      dir="${dir%/}"
      target="$DEST/$(basename "$dir")"
      if [ -L "$target" ] && [ "$(readlink "$target")" = "$dir" ]; then
        rm "$target"
        echo "removed $target"
      fi
    done
    ;;
  check)
    check
    ;;
  *)
    echo "usage: $0 [install|uninstall|check]" >&2
    exit 2
    ;;
esac
