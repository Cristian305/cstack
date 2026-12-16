# Review checklist

Adapted from gstack `review/checklist.md`, the mattpocock `code-review` smell baseline, and pstack `blast-radius`. Cite `file:line` and suggest a fix. Flag only real problems.

## Pass 1: critical

### Data safety
- String-interpolated SQL. Use parameterized queries or the ORM.
- Check-then-set (TOCTOU) that should be one atomic `UPDATE ... WHERE`.
- Find-or-create without a unique index, so concurrent calls create duplicates.
- Status transitions without `WHERE old_status = ?`.
- N+1 queries in loops or views.
- Direct DB writes that skip model validation.

### Races and concurrency
- Read-modify-write on shared state without a lock, constraint, or atomic op.
- Async work fired without await or error handling (floating promises).
- Shared mutable module-level state in a server handler.

### Trust boundaries
- User input or **LLM output** written to the DB, mailers, URLs, or shell without validation.
- LLM-produced URLs fetched without an allowlist (SSRF).
- LLM output stored in a vector DB or knowledge base without sanitizing (stored prompt injection).
- Tool or structured output used without a shape check.
- Unsafe HTML (`dangerouslySetInnerHTML`, `v-html`, `|safe`) on user data.

### Injection
- `shell=True` or `exec`/`child_process.exec` with interpolated strings. Use argument arrays.
- `eval`/`exec` on untrusted or model-generated code.
- Path traversal: user input joined into filesystem paths.

### Enum and value completeness (read outside the diff)
When the diff adds an enum value, status, type constant, or loosens what an input accepts:
- **Read** (not just grep) every consumer that switches on, filters by, serializes, or displays it.
- Check allowlists and arrays holding sibling values.
- Check `switch`/`if` chains for a wrong default fall-through.
- Frontend, backend, DB constraint, and API schema all agree.

### Gate integrity
Flag and **ask** (never auto-fix) any hunk that removes or skips a test, updates a snapshot without its owning test, raises a timeout or threshold, adds a lint or type suppression, swallows an exception, or sniffs the environment to change behavior under test. The question for each: does this silence the failure it was added for, or is it justified by evidence in this diff?

### Secrets
API keys, tokens, `.env` contents, or credentials in code, logs, test fixtures, or error messages.

## Pass 2: informational

- **Async/sync mixing:** blocking I/O (`fs.readFileSync`, `requests.get`, `time.sleep`) inside async handlers.
- **Field names:** ORM column names checked against the real schema, since a wrong name silently returns empty.
- **Type coercion at boundaries:** number vs string across JSON, especially for hashing or comparison.
- **Time windows:** "today" keys that assume 24h, or a timezone mismatch between related features.
- **Completeness gaps:** a partial enum handled, a missing error path, or a negative test missing where the happy-path test exists (P1).
- **Dead code:** replaced functions, imports, flags, or config left behind (P2).
- **Docs drift:** README, docs, or comments that describe the old behavior (P19).
- **LLM prompts:** tools listed in a prompt that aren't wired up, or limits stated in several places that could drift.

## Smell baseline (judgment calls; the repo's documented standards override)
Mysterious name · duplicated code · feature envy · data clumps · primitive obsession · repeated switches · shotgun surgery · divergent change · speculative generality · message chains · middle man · refused bequest.

## Before saying "clean"
On a non-trivial diff, explicitly verify:
1. null, undefined, empty, and falsy handling (`0`, `""`, `[]`)
2. mutated globals or env, and preserved defaults
3. side effects and hooks still firing in the right order relative to early returns and throws
4. guard conditions not widened or narrowed beyond the task
