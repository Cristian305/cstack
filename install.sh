#!/usr/bin/env bash
# Link this repo into Claude Code's skills folder so edits here are live.
set -euo pipefail
repo="$(cd "$(dirname "$0")" && pwd)"
target="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}/cstack"
mkdir -p "$(dirname "$target")"
if [[ -L "$target" ]]; then
  ln -sfn "$repo" "$target"
elif [[ -e "$target" ]]; then
  echo "$target exists and is not a symlink. Move it aside, then rerun." >&2
  exit 1
else
  ln -s "$repo" "$target"
fi
echo "linked $target -> $repo"
