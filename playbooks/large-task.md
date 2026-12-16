# Large or unattended task

**You own the workflow.** When the task spans many units, repos, or hours, design the run before doing it.

## A. Frame
- Write **done** as a falsifiable predicate (P7).
- State the scope in units and the blockers grounding surfaced.
- Rigor level: one-way doors and high blast radius get more gates. Present the framing once before a multi-hour run, then proceed.

## B. Design the run
- Run `plan.md` steps 1 and 2.
- **Build the verification harness first**, with a baseline captured from the pre-change state, so each check reads "old vs new".
- Break the work into atomic, independently landable units, riskiest unknown first. Scaffold and verification come before features.
- **Fan out only across seams.** Parallel subagents get disjoint files, or their own worktree via `isolation: "worktree"`. Shared writes stay serialized (P16). Don't over-fan.
- Write the unit list into the todo list. That list is what the human reviews.

## C. Loop each unit
Hypothesis, smallest change, check against the predicate on the real artifact, then keep it or revert it. A unit is VERIFIED, NOT VERIFIED, or INCONCLUSIVE. If a worker games a gate, reset and tighten the brief. If the gate itself is wrong, fix it in its own change, with the user's approval (P8).

## D. Decision log
Keep `.scratch/cstack-log.md` (or the PR description) updated as each unit lands: the unit, the decision, the evidence, and the result. This is what lets the human come back and trust the run. Don't commit it unless asked.

## E. Hand back
Check the whole against the predicate on the real product. Turn any recurring correction into a lint, test, or script (P11).

**Reply:** the run design, the rigor level and why, the log path, what is verified, and what is still open.
