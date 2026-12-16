# Debugging reference

Adapted from mattpocock/skills `diagnosing-bugs`.

## The feedback loop is the skill

With a tight pass/fail signal that goes red on *this* bug, you will find the cause. Without one, reading code won't save you. Spend disproportionate effort here.

**Ladder, try in order:**
1. A failing test at whatever seam reaches the bug (unit, integration, e2e)
2. A curl or HTTP script against the running dev server
3. A CLI call with a fixture input, diffing stdout against a known-good snapshot
4. A headless browser script (Playwright) asserting on DOM, console, or network
5. Replay a captured request, payload, or event log through the code path in isolation
6. A throwaway harness: one function call with mocked deps that hits the bug path
7. A property or fuzz loop over 1000 random inputs, for "sometimes wrong"
8. A bisection harness with `git bisect run <loop>` between a known-good and a known-bad commit
9. A differential: the same input through the old and new versions or configs, outputs diffed
10. A human-in-the-loop script, as a last resort, which still captures structured output

**Tighten it:** make it faster (narrow scope, cache setup), sharper (assert the exact symptom, not "didn't crash"), and deterministic (pin time, seed RNG, isolate the filesystem, stub the network).

**Flaky bugs:** raise the reproduction rate instead of chasing one clean repro. Loop 100 times, parallelize, add stress, inject sleeps. A 50% flake is debuggable and a 1% flake is not.

**Phase 1 done when** you can name one command that you already ran, and it:
- [ ] drives the real bug path and asserts the user's exact symptom
- [ ] gives the same verdict every run (or has a pinned high rate)
- [ ] runs in seconds
- [ ] runs unattended

If you notice yourself reading code to build a theory before this command exists, stop.

## Redact
Write `<REDACTED>` in place of secrets in anything you show. Keep credentials in env vars, not in scripts.

## Instrumentation
- A debugger or REPL beats logs. Targeted logs go at the boundaries that distinguish hypotheses. Never "log everything and grep".
- Tag every debug log with `[DEBUG-<4 chars>]` so cleanup is one grep.
- Perf: logs are usually wrong. Take a baseline measurement, then bisect.

## Cleanup checklist
- [ ] The original repro no longer reproduces
- [ ] The regression test passes, or the missing seam is documented as a finding
- [ ] `grep -rn "\[DEBUG-"` returns nothing
- [ ] Throwaway harnesses are deleted
- [ ] The confirmed hypothesis is stated in the commit message
