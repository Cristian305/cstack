#!/usr/bin/env bash
# Link this repo into Claude Code so edits here are live:
#   the skill  -> ~/.claude/skills/cstack
#   each agent -> ~/.claude/agents/<name>.md
set -euo pipefail
repo="$(cd "$(dirname "$0")" && pwd)"
claude_dir="${CLAUDE_DIR:-$HOME/.claude}"

# link SRC DEST: create or refresh a symlink, never replace a real file.
link() {
  local src=$1 dest=$2
  mkdir -p "$(dirname "$dest")"
  if [[ -e "$dest" && ! -L "$dest" ]]; then
    echo "skip: $dest exists and is not a symlink. Move it aside, then rerun." >&2
    return 1
  fi
  ln -sfn "$src" "$dest"
  echo "linked $dest -> $src"
}

status=0
link "$repo" "$claude_dir/skills/cstack" || status=1
for agent in "$repo"/agents/*.md; do
  link "$agent" "$claude_dir/agents/$(basename "$agent")" || status=1
done
exit $status
