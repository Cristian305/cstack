# Testing reference

Adapted from mattpocock/skills `tdd`, pstack `test-behavior-not-implementation`, and astack AGENTS.md.

## Seams
A **seam** is the public interface where you observe behavior without reaching inside. Tests live at seams, never against internals. Prefer existing seams. Use the highest seam that is still fast. The fewer seams, the better.

## The loop
- **Red before green.** Write the failing test and run it. It must fail *for the right reason*, so read the failure message. Then write only enough code to pass it.
- **Vertical slices.** One test, one minimal implementation, repeat. Writing all the tests first locks in imagined behavior.
- **Refactor after green**, in the review stage, not mid-loop.

## Anti-patterns (each is a review finding)
- **Implementation-coupled:** mocks internal collaborators, tests private methods, or verifies through a side channel. The tell is that it breaks on a refactor that didn't change behavior.
- **Tautological:** the expected value is computed the way the code computes it (`expect(add(a,b)).toBe(a+b)`). Use a literal from the spec or a worked example.
- **Mock drift:** a mock returns something the real dependency never would. Base mocks on recorded responses, the dependency's types, or its docs.
- **Can't fail:** asserts its own setup, has no negative case, or has a loose matcher (`toBeTruthy` on an object).
- **Timing-dependent:** `expect(elapsed).toBeLessThan(400)` or a fixed sleep then assert. Use an injected clock, fake timers, or poll with a deadline.
- **Counted keystrokes:** N× `Tab` to reach an element. Locate it by role, label, or test id instead.

## Rules
- Mock only at system boundaries (network, clock, randomness, third-party APIs). Tests never hit the real network.
- Assert the error *type* or code that callers branch on, not the message text.
- Pair "this never happens" with a test where it does happen.
- Regression test names state the behavior: `keeps separate routes independent`, not `fix bug 123`.
- Filesystem tests use temp dirs and clean up.
- Never lower a coverage threshold or skip a test to get green (P8).

## Quick checklist per test
1. Break the behavior. Does it fail? (If not, it proves nothing.)
2. Change the internals and keep the behavior. Does it pass? (If not, it's coupled.)
