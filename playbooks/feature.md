# Feature

**You own the design.** Plan, implement in verifiable slices, prove it.

1. **Ground.** Read the affected subsystem, its callers, and its tests. Search for existing helpers and libraries first (P10). Read the repo's CLAUDE.md / AGENTS.md.
2. **Scope check.** What is the minimum that covers the whole requirement (P1)? What is explicitly out of scope? On L tier, run `plan.md` first.
3. **Name the data shape** before logic (P5). Types, state, owner of each piece of state, and where validation happens (P6). If it crosses a function boundary, sketch **two** different shapes per `../reference/design.md` and pick one, giving the reason in one line.
4. **Agree the test seams.** List the public interfaces you will test, each with a one-line note on what it catches. On S and M tier, state them and proceed. On L tier, confirm them with the user.
5. **Vertical TDD slices** (`../reference/testing.md`). One test, the minimal code, green, then the next test. Not all tests first. Run typecheck and the single test file often. Run the full suite at the end.
6. **Throughput check (M and L).** Write four lines: blocking first steps, independent workstreams (disjoint files can go to parallel subagents), shared mutable state (split it, P16), and the smallest safe decomposition. Use `n/a: <reason>` where a line does not apply.
7. **Ripple.** New enum value, status, or field? Read every consumer, not just grep hits: switches, allowlists, serializers, frontend dropdowns, DB schema (`../reference/review-checklist.md` §Enum). Update docs and examples that mention the changed API (P19).
8. **Verify on the real surface.** Hit the endpoint, run the CLI, or drive the UI (the `run` skill or `playwright-frontend-tester`). Unit tests alone don't prove a feature.
9. **Review.** Run `preflight`. On L tier, also get an independent `/code-review` or a subagent review given the diff, not your conclusions.
10. **Commits:** small and ordered, one concern each (P20).

**Reply:** what you built, the shape you chose and the alternative you rejected, how it was verified (real output), and open decisions.
