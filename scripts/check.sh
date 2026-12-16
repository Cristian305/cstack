#!/usr/bin/env bash
# Lint the skill: frontmatter, cross-file references, and principle IDs.
set -euo pipefail
cd "$(dirname "$0")/.."
fail=0
err() { echo "FAIL: $*"; fail=1; }

# 1. SKILL.md frontmatter has name and description.
head -1 SKILL.md | grep -qx -- '---' || err "SKILL.md must start with frontmatter"
grep -qE '^name: cstack$' SKILL.md || err "SKILL.md frontmatter missing 'name: cstack'"
grep -qE '^description: .+' SKILL.md || err "SKILL.md frontmatter missing description"

# 2. Every backticked *.md path resolves, relative to the citing file or the repo root.
skip='^(CLAUDE|AGENTS|CONTRIBUTING|README)\.md$|^preflight/|^~/|^\.scratch/|<|^review/checklist\.md$'  # placeholders and external paths
while IFS= read -r file; do
  dir=$(dirname "$file")
  for ref in $(grep -oE '`[^` ]+\.md`' "$file" | tr -d '`' | sort -u); do
    [[ $ref =~ $skip ]] && continue
    [[ -f "$dir/$ref" || -f "$ref" || -f "playbooks/$ref" ]] || err "$file -> $ref not found"
  done
done < <(git ls-files '*.md')

# 3. Every cited principle ID is defined in principles.md.
defined=$(grep -oE '^\*\*P[0-9]+\.' principles.md | grep -oE 'P[0-9]+' | sort -u)
for id in $(git ls-files '*.md' | xargs grep -ohE '\bP[0-9]+\b' | sort -u); do
  grep -qx "$id" <<<"$defined" || err "principle $id cited but not defined"
done

# 4. Each agent's frontmatter name matches its file, and SKILL.md names every shipped agent.
for agent in agents/*.md; do
  name=$(basename "$agent" .md)
  grep -qE "^name: $name\$" "$agent" || err "$agent frontmatter name must be '$name'"
  grep -qE '^description: .+' "$agent" || err "$agent frontmatter missing description"
  grep -q "\`$name\`" SKILL.md || err "$agent is not referenced in SKILL.md"
done

[[ $fail -eq 0 ]] && echo "ok" || exit 1
