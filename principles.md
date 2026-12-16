# cstack principles

IDs are stable. Playbooks and replies cite them. If you remove one, leave the gap.

## Core

**P1. Complete coverage, minimal code.** Cover the whole requirement: every real behavior, error path, and reachable edge case, with tests. Do it with the fewest moving parts. If approach A covers 100% and B covers 90%, pick A. If both cover 100%, pick the smaller diff. Code beyond the requirement is not completeness. *(gstack "boil the ocean", pstack laziness protocol)*

**P2. Subtract before you add.** Delete dead code, collapse one-caller wrappers, and remove orphaned references before building the new shape. No speculative validators, flags, hooks, or parameters for needs that do not exist yet. When you replace something, the old thing is gone in the same change. *(pstack)*

**P3. Fix root causes.** The root cause is the first place the system did something wrong. Ask whether the triggering state is legitimate. If it is, handle it where the code broke. If it should never exist, a guard there hides the bug, so find what produced it. Guards, retries, swallowed errors, and clamped values are the usual ways to hide one. Fix the pattern everywhere it occurs, not just the instance. *(pstack)*

**P4. Attack the premise.** When two fixes built on the same assumption both fail, stop. Write the assumption down as one sentence and test it directly before writing a third fix. *(pstack)*

## Design

**P5. Model the domain.** Encode rules in structure, not scattered conditionals. Use a state machine instead of several booleans that must stay in sync. Use a discriminated union or registry instead of the same `if/else` chain in several files. Use a typed model instead of loose params. Don't force it: boring local code stays boring. The tell that you skipped this is a feature that adds one more branch to an existing chain. *(pstack)*

**P6. Boundary discipline.** Validate and parse at system boundaries: HTTP input, env/config, external APIs, DB rows, LLM output. Convert to domain types there. Inside, trust the types, with no re-validation or redundant null checks. Keep business logic in pure functions. The framework shell that calls them stays thin. Make illegal states unrepresentable. Use `unknown` over `any`, and narrow with type guards instead of casts. *(pstack, astack)*

**P13. Deep modules.** A small interface over a lot of behavior. Apply the deletion test: if deleting a module makes complexity reappear across callers, it earns its keep. If complexity vanishes, it was a pass-through, so inline it. One adapter is a hypothetical seam and two adapters make a real one. Don't add an interface until something varies across it. *(mattpocock)*

**P14. Idempotent operations.** Commands, migrations, jobs, and retries converge to the same end state when run twice or interrupted. *(pstack)*

**P15. Migrate callers, then delete.** When a new internal API replaces an old one, move every caller and delete the old one in the same change. No compatibility shims or parallel old and new paths unless the API is public. *(pstack)*

**P16. Separate before serializing.** If concurrent actors could write the same row, file, key, or branch, remove the sharing first: partition, give each its own copy, or use atomic DB operations. Lock only for real invariants. *(pstack)*

## Verification

**P7. Prove it works.** Check the real thing. Run the feature, hit the endpoint, read the actual value, inspect the diff. Proxies like "it compiles", file timestamps, or a subagent's self-report do not count. When a check passes too easily, suspect the check. A verdict is VERIFIED, NOT VERIFIED, or INCONCLUSIVE, and inconclusive is not a pass. *(pstack)*

**P8. Gate integrity.** A gate is anything that would have failed the change: a test, assertion, threshold, timeout, lint rule, type check, or CI job. Never relax a gate to get green. A single-line suppression needs a written reason. Any gate relaxation in a diff goes to the human as a decision. *(gstack, astack)*

**P9. Test behavior, not implementation.** A test asserts what callers can observe: return values, errors, readable state, and calls to external systems. Judge each test against two imagined edits. If you break the behavior, the test must fail. If you change the internals and keep the behavior, the test must pass. Expected values come from the spec or a known-good literal, never recomputed the way the code computes them. *(pstack, mattpocock)*

**P17. Sequence verifiable units.** Break multi-step work into small units that each end in a check. Verify each before starting the next. Order commits so the history proves itself: the failing test first, then the fix. *(pstack)*

**P18. Explain the number.** Before trusting a measurement (a speedup, latency, or eval score), find what limits it and rule out that it measured something else: warm cache, a different dataset, or noise. Report the baseline, the after value, the delta, and how many runs. *(pstack)*

## Process

**P10. Search before building.** First ask whether this is already solved in the repo, the standard library, or a dependency. Layer 1 is tried and true. Layer 2 is new and popular, so scrutinize it. Layer 3 is first-principles reasoning about this specific problem, and it's the most valuable. Call it out when Layer 3 says the conventional answer is wrong here. *(gstack)*

**P11. Encode lessons in structure.** If you are writing the same instruction a second time, turn it into a lint rule, type, test, or script instead of more prose. *(pstack)*

**P12. Guard the context window.** Route bulk reads, broad searches, and independent review to subagents and keep summaries in the main thread. Give subagents file paths, not pasted dumps. *(pstack)*

**P19. Code is the source of truth.** Docs, comments, and READMEs describe the code as it is. When they disagree, fix the prose or fix the code and its tests. When you change an API, find every doc and example that mentions it and update them in the same change. *(astack)*

**P20. Small, focused changes.** One concern per commit. Don't mix a refactor with a behavior change. *(astack)*
