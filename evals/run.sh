#!/usr/bin/env bash
# Run cstack evals: each case copies the fixture into a fresh git repo, runs
# `claude -p` with the case prompt, then grades the transcript and the repo.
#
#   ./evals/run.sh                 run every case
#   ./evals/run.sh bug-fix         run some cases
#   ./evals/run.sh --baseline      skip Claude; checks should FAIL (proves they can)
#   ./evals/run.sh --regrade DIR   re-grade a saved results DIR without calling Claude
#
# Env: CSTACK_EVAL_MODEL (default: CLI default), CSTACK_EVAL_BUDGET (USD per case, default 3)
set -uo pipefail
export EVALS="$(cd "$(dirname "$0")" && pwd)"
baseline=0 regrade=
[[ ${1:-} == --baseline ]] && { baseline=1; shift; }
[[ ${1:-} == --regrade ]] && { regrade=$2; shift 2; }
cases=("$@")
[[ ${#cases[@]} -eq 0 ]] && cases=($(ls "$EVALS/cases"))
results="${regrade:-$EVALS/results/$(date +%Y%m%d-%H%M%S)}"
mkdir -p "$results"

pass=0 fail=0
expect_text() { # REGEX DESCRIPTION: grade the final reply
  if grep -qiE -- "$1" "$OUT"; then ok "$2"; else no "$2"; fi
}
expect_cmd() {  # SHELL DESCRIPTION: grade the repo state
  if (cd "$WORK" && bash -c "$1") >/dev/null 2>&1; then ok "$2"; else no "$2"; fi
}
ok() { echo "  PASS  $1"; ((pass++)); }
no() { echo "  FAIL  $1"; ((fail++)); }

for name in "${cases[@]}"; do
  dir="$EVALS/cases/$name"
  [[ -f $dir/prompt.txt ]] || { echo "no such case: $name" >&2; exit 2; }
  export WORK="$results/$name/repo" OUT="$results/$name/reply.md"
  if [[ -n $regrade ]]; then
    echo "== $name (regrade)"
    python3 "$EVALS/reply.py" "$results/$name/run.jsonl" > "$OUT"
    source "$dir/check.sh"
    continue
  fi
  mkdir -p "$WORK" && cp "$EVALS/fixture/"* "$WORK/"
  (cd "$WORK" && git init -q && git add -A && git -c user.name=eval -c user.email=eval@localhost commit -qm fixture)
  [[ -f $dir/setup.sh ]] && (cd "$WORK" && git config user.name eval && git config user.email eval@localhost && source "$dir/setup.sh")

  echo "== $name"
  if [[ $baseline -eq 1 ]]; then
    : > "$OUT"
  else
    (cd "$WORK" && claude -p "$(cat "$dir/prompt.txt")" \
        --output-format stream-json --verbose --no-session-persistence \
        --permission-mode acceptEdits \
        --allowedTools "Read" "Grep" "Glob" "Edit" "Write" "Bash(python3:*)" "Bash(git status:*)" "Bash(git diff:*)" "Bash(git log:*)" "Bash(ls:*)" "Bash(cat:*)" \
        --max-budget-usd "${CSTACK_EVAL_BUDGET:-3}" \
        ${CSTACK_EVAL_MODEL:+--model "$CSTACK_EVAL_MODEL"} \
      > "$results/$name/run.jsonl" 2> "$results/$name/stderr.log")
    python3 "$EVALS/reply.py" "$results/$name/run.jsonl" > "$OUT" \
      || echo "  (no JSON result, see $results/$name/stderr.log)"
  fi
  source "$dir/check.sh"
done

echo "== $pass passed, $fail failed. Transcripts and repos: $results"
[[ $fail -eq 0 ]]
