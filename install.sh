#!/usr/bin/env bash
# Symlink skills from this repo into the agent skill folders.
#
# Usage:
#   ./install.sh                 link everything in skills/
#   ./install.sh --experimental  also link everything in skills-experimental/
#   ./install.sh --uninstall     remove every link that points into this repo
#
# Safe to re-run: existing links are refreshed, real folders are never touched,
# and links into this repo whose skill no longer exists are removed.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILLS_DSTS=(
  "$HOME/.claude/skills"   # Claude Code
  "$HOME/.agents/skills"   # shared location read by other agents (Codex, Pi, ...)
)

SRC_DIRS=("$REPO_DIR/skills")
UNINSTALL=0
for arg in "$@"; do
  case "$arg" in
    --experimental) SRC_DIRS+=("$REPO_DIR/skills-experimental") ;;
    --uninstall)    UNINSTALL=1 ;;
    -h|--help)      sed -n '2,10p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *)              echo "unknown option: $arg" >&2; exit 1 ;;
  esac
done

# Remove links that point into this repo: all of them when uninstalling,
# otherwise only the ones whose target is gone (renamed or moved skills).
for skills_dst in "${SKILLS_DSTS[@]}"; do
  [ -d "$skills_dst" ] || continue
  for link in "$skills_dst"/*; do
    [ -L "$link" ] || continue
    target="$(readlink "$link")"
    case "$target" in
      "$REPO_DIR"/*)
        if [ "$UNINSTALL" -eq 1 ] || [ ! -e "$link" ]; then
          echo "remove: $(basename "$link") ($skills_dst)"
          rm "$link"
        fi
        ;;
    esac
  done
done

[ "$UNINSTALL" -eq 1 ] && exit 0

for skills_dst in "${SKILLS_DSTS[@]}"; do
  mkdir -p "$skills_dst"
done

for src_dir in "${SRC_DIRS[@]}"; do
  for skill_dir in "$src_dir"/*/; do
    [ -f "$skill_dir/SKILL.md" ] || continue
    skill_dir="${skill_dir%/}"
    name="$(basename "$skill_dir")"

    for skills_dst in "${SKILLS_DSTS[@]}"; do
      target="$skills_dst/$name"

      if [ -L "$target" ]; then
        if [ "$(readlink "$target")" = "$skill_dir" ]; then
          echo "ok:     $name ($skills_dst)"
          continue
        fi
        echo "relink: $name -> $skill_dir ($skills_dst)"
        rm "$target"
      elif [ -e "$target" ]; then
        echo "skip:   $name (a real folder already exists at $target)"
        continue
      else
        echo "link:   $name -> $skill_dir ($skills_dst)"
      fi

      ln -s "$skill_dir" "$target"
    done
  done
done
