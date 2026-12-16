# Bug fix

**You own the fix and its proof.** Every shipped line traces to runtime evidence. A change that "might help" is a hypothesis and does not ship. When evidence refutes a hypothesis, revert what it motivated.

Read `../reference/debugging.md` before step 1. It holds the feedback-loop ladder and the completion checklists.

1. **Build a feedback loop.** Get one command that goes red on this exact symptom, is deterministic, and runs in seconds. You must have run it and seen it fail. No loop means no theorizing. If you truly cannot build one, stop and say what you tried and what you need from the user.
2. **Minimize.** Shrink the repro until every remaining piece is load-bearing.
3. **Hypothesize.** Write 3 to 5 ranked, falsifiable hypotheses in this form: "If X is the cause, changing Y makes it disappear." Show them to the user, but don't block on a reply.
4. **Instrument and eliminate.** Each probe maps to one hypothesis. Change one variable at a time. Tag debug logs `[DEBUG-xxxx]`. For regressions between two known states, use `git bisect run` with the loop. If two fixes on the same assumption fail, apply P4.
5. **Fix at the root** (P3). Ask whether the triggering state is legitimate. Then grep for the same fault pattern elsewhere and fix those too, or list them.
6. **Regression test first.** Turn the minimal repro into a failing test at a seam that exercises the real bug pattern. Watch it fail, apply the fix, and watch it pass. If no correct seam exists, that is a finding: report it, and don't fake one.
7. **Re-run the original loop** on the unminimized scenario.
8. **Clean up.** Remove `[DEBUG-` logs (grep the prefix) and throwaway harnesses. Run `preflight`.
9. **Commit order:** the failing test, then the fix (P17). The message states the root cause.

**Reply:** what was broken, the root cause, the fix, other instances found, and failing-then-passing output pasted verbatim (trimmed).
