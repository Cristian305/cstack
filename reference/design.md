# Design reference

Adapted from mattpocock/skills `codebase-design` and pstack `architect`, `model-the-domain`, and `boundary-discipline`.

## Before writing logic
1. **Trace** every system the change touches: callers, consumers, storage, wire formats, feature flags.
2. **Name the data shape.** What are the core types? Who owns each piece of state, and is there exactly one owner? Where does external data get parsed into domain types?
3. **Sketch two different shapes.** Write the types, signatures, and module boundaries for each. Pick the one where:
   - each piece of state has one owner
   - each task has one way to do it
   - callers need to know the least
   - illegal states can't be represented
   If workarounds keep repeating, redesign instead of patching.

## Vocabulary
- **Module:** anything with an interface and an implementation (a function, class, package, or slice).
- **Interface:** everything a caller must know: types, invariants, ordering, error modes, config, and performance.
- **Depth:** behavior per unit of interface. Deep is good and shallow (a pass-through) is bad.
- **Seam:** where an interface lives, and where you can swap behavior and test.
- **Adapter:** a concrete thing at a seam (Postgres repo, in-memory fake).

## Tests for a design
- **Deletion test:** delete the module in your head. If complexity reappears across callers, keep it. If it vanishes, inline it.
- **Two-adapter rule:** don't add an interface until two real implementations exist (production plus a test fake counts).
- **Testability:** accept dependencies instead of constructing them inside, return results instead of mutating, and keep the surface small.

## Structures that delete branches
| Smell | Structure |
|---|---|
| 2+ booleans that must stay in sync | state machine or discriminated union |
| Same `switch`/`if` chain on a type in several files | registry or map, or polymorphism |
| Same 3 params travel together | one type |
| A string standing in for a domain concept | branded or opaque type |
| Ad-hoc mutations of shared state | reducer or pure function plus thin shell |

Don't force any of these. Boring local code that's clear and unlikely to grow stays as it is.

## Boundaries
Validate at HTTP, CLI, env, DB rows, external APIs, and LLM output. Inside, trust the types. Business logic is pure. Transport and framework types stay out of the domain.

## Scalability checklist (M and L tier)
- Access patterns: what queries run, how often, at what cardinality? Index for them, and avoid N+1.
- Unbounded inputs: is there pagination, a limit, streaming? Watch for anything that loads "all rows".
- Concurrency: what happens with two simultaneous requests? Use atomic updates, unique constraints, idempotency keys (P14, P16).
- Failure: timeouts, retries with backoff, partial failure, what the user sees.
- Storage shape: fields queried or updated on their own get columns. JSON fits a document read and written whole.
- Statelessness: can this run on N instances? Avoid in-memory state that must be shared.
