#!/usr/bin/env bash
# Install this repository's skills and Claude agent definitions by symlink.
#   ~/.claude/skills/<skill>    -> <repo>/<skill>
#   ~/.claude/agents/<skill>.md -> <repo>/<skill>/agents/claude.md
# An existing file that is not already the right symlink is moved aside to
# <file>.bak.<timestamp>, never deleted. Safe to run again.
set -euo pipefail
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
skills="${CLAUDE_HOME:-$HOME/.claude}/skills"
agents="${CLAUDE_HOME:-$HOME/.claude}/agents"
mkdir -p "$skills" "$agents"
stamp="$(date +%Y%m%d%H%M%S)"

link() {  # link <target> <linkpath>
  local target="$1" path="$2"
  if [ -L "$path" ] && [ "$(readlink "$path")" = "$target" ]; then return; fi
  if [ -e "$path" ] || [ -L "$path" ]; then
    mv -- "$path" "$path.bak.$stamp"
    echo "moved aside: $path.bak.$stamp"
  fi
  ln -s -- "$target" "$path"
  echo "linked: $path -> $target"
}

for dir in "$repo"/*/; do
  name="$(basename "$dir")"
  [ -f "$dir/SKILL.md" ] || continue
  link "$repo/$name" "$skills/$name"
  if [ -f "$dir/agents/claude.md" ]; then
    link "$repo/$name/agents/claude.md" "$agents/$name.md"
  fi
done
