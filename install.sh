#!/usr/bin/env bash
# Link every skill in this repo into Claude Code's personal skills folder,
# so they are available in every project and every Conductor workspace.
#
#   ./install.sh             link skills into ~/.claude/skills
#   ./install.sh uninstall   remove the links this script created
#   ./install.sh commands    also link each skill as a slash command in
#                            ~/.claude/commands (fallback if skills don't show up)
#   ./install.sh check       show which CLIs team-build can reach
#
# Set CLAUDE_SKILLS_DIR to install somewhere else.
set -euo pipefail

REPO="$(cd "$(dirname "$0")" && pwd -P)"
DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
CMDS="${CLAUDE_COMMANDS_DIR:-$HOME/.claude/commands}"

check() {
  echo "CLIs used by team-build:"
  for c in claude agy grok codex; do
    if command -v "$c" >/dev/null 2>&1; then
      printf '  %-7s %s\n' "$c" "$(command -v "$c")"
    else
      printf '  %-7s not found\n' "$c"
    fi
  done
  echo "agy is the Antigravity CLI (Gemini). Each CLI must also be signed in."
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
    for target in "$DEST"/*; do
      [ -L "$target" ] || continue
      [ -e "$target" ] && continue
      case "$(readlink "$target")" in
        "$REPO"/skills/*) rm "$target"; echo "removed stale link $target" ;;
      esac
    done
    echo
    check
    ;;
  commands)
    mkdir -p "$CMDS"
    for dir in "$REPO"/skills/*/; do
      dir="${dir%/}"
      [ -f "$dir/SKILL.md" ] || continue
      target="$CMDS/$(basename "$dir").md"
      if [ -e "$target" ] && [ ! -L "$target" ]; then
        echo "skipped $(basename "$dir"): $target already exists and is not a link"
        continue
      fi
      ln -sfn "$dir/SKILL.md" "$target"
      echo "linked  /$(basename "$dir") -> $target"
    done
    ;;
  uninstall)
    for dir in "$REPO"/skills/*/; do
      dir="${dir%/}"
      for target in "$DEST/$(basename "$dir")" "$CMDS/$(basename "$dir").md"; do
        if [ -L "$target" ]; then
          case "$(readlink "$target")" in
            "$dir"|"$dir/SKILL.md") rm "$target"; echo "removed $target" ;;
          esac
        fi
      done
    done
    ;;
  check)
    check
    ;;
  *)
    echo "usage: $0 [install|commands|uninstall|check]" >&2
    exit 2
    ;;
esac
