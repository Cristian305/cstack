# Writing reference: commits, PRs, replies

Adapted from pstack `unslop` and `technical-writing`.

## Commits
- Conventional Commits: `feat(scope): ...`, `fix(scope): ...`, `refactor: ...`, `test: ...`, `chore: ...`.
- Subject in imperative mood, under 72 characters, saying what changed.
- The body says **why**, and for bug fixes the root cause. Include the failing test name when one was written first.
- One concern per commit (P20).

## PR description
Use `../templates/pr.md`.

## Prose rules
- Short declarative sentences, one idea each. Active voice, naming the actor.
- Give the number, not an adverb. Name the mechanism, not the feeling.
- Use plain words: "use", not "leverage" or "utilize".
- Avoid these words: additionally, crucial, delve, enhance, robust, seamless, comprehensive, pivotal, showcase, leverage.
- No "not just X, but Y". No praise openers. No "I hope this helps" closers. No generic conclusions.
- One name per thing, repeated consistently.
- Sentence-case headings. No decorative emoji.
- Cut any sentence that could appear unchanged in another project's docs.
