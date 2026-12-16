# Review

**You own the verdict.** Report concrete defects shown by the diff and its callers. Don't pad with speculative nits.

1. **Pin the target.** Uncommitted changes, `git diff --merge-base <base>` plus untracked files, or a PR. Confirm it is non-empty.
2. **Classify** the diff as application, infra/CI, scripts, docs, or mixed. This decides which checklist sections apply.
3. **Run `preflight`** for the repo's real gates (lint, types, tests, secrets, dead code). Use its per-repo commands.
4. **Critical pass** using `../reference/review-checklist.md`, Pass 1 first: data safety, races, trust boundaries (including LLM output), injection, enum/value completeness, and gate integrity. Enum completeness requires reading code outside the diff.
5. **Spec pass**, kept separate from standards. If there is an issue or spec, list what is missing or partial, what was not asked for (scope creep), and what looks implemented but wrong. Don't merge or rerank the two axes.
6. **Blast radius** for risky changes. Find the one fact the change is safe because of, and prove it with a script or test if you can (the Investigation ladder in `investigate.md`, step 3).
7. **Before reporting "clean"** on a non-trivial diff, explicitly check:
   - null, undefined, empty, and falsy handling
   - mutated globals or env
   - call ordering versus early returns and thrown errors
   - guard conditions widened or narrowed beyond scope
8. **Fix-first.** Apply obvious mechanical fixes directly. Batch the genuinely ambiguous ones into one question. Gate relaxations (P8) are always a question, never an auto-fix.
9. For an independent second read on L tier, use `/code-review` or `/security-review`, or a subagent given only the diff and the checklist.

**Output:**
```
Review: N issues (X critical, Y informational)
FIXED:       [file:line] problem → fix
NEEDS INPUT: [file:line] problem → recommended fix
SPEC:        missing / extra / wrong (quote the spec line)
```
