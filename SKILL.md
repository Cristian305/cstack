---
name: cstack
description: Rigorous engineering mode for non-trivial coding work. Classifies the task (plan, feature, bug fix, refactor, perf, investigation, review, large/unattended) and runs a matching playbook with scaled rigor, verified results, and minimal diffs. Use for /cstack, or when the user asks to build, fix, debug, refactor, optimize, plan, or understand code and the change is more than a one-line edit.
argument-hint: "[task description]"
user-invocable: true
---

# cstack

A router. Read the task, pick a rigor tier and a playbook, run it, verify against the real artifact, report with evidence.

Paths below are relative to this file's folder (`~/.claude/skills/cstack/`).

## Step 0. Frame (always, one short block in your first reply)

1. **Goal.** Restate what the user wants in one sentence.
2. **Smallest change** that meets it.
3. **Playbook** you picked, and **tier** (S / M / L).
4. **Done means:** a falsifiable check ("`pnpm test foo` passes and the endpoint returns 404 for unknown ids"), not "it works".

Then proceed. Do not wait for approval on reversible work.

## Step 1. Pick the tier

| Tier | When | Rigor |
|---|---|---|
| **S** | One file or a few local lines, obvious shape, low blast radius | Playbook steps inline, run the relevant test, skip subagents |
| **M** | Several files, one subsystem, crosses a function boundary | Full playbook, `reference/design.md` before coding, `preflight` before commit |
| **L** | 8+ files, 2+ new modules/services, cross-repo, schema/API change, or unattended run | `playbooks/plan.md` first, the scope challenge is mandatory, then the work playbook in verifiable units, with independent review |

Bias one tier up for one-way doors: schema migrations, public API changes, auth, payments, data deletion.

## Step 2. Pick the playbook

Read the playbook file in full and copy its steps into the todo list before starting.

| Task | Playbook |
|---|---|
| "How does X work / why / are we sure" (read-only) | `playbooks/investigate.md` |
| Something broken, throwing, failing, flaky | `playbooks/bug-fix.md` |
| New or changed behavior | `playbooks/feature.md` |
| Same behavior, better structure | `playbooks/refactor.md` |
| Slow, heavy, measured regression | `playbooks/perf.md` |
| Design a change before building, write a spec, size the work | `playbooks/plan.md` |
| Review a diff, branch, or PR | `playbooks/review.md` |
| Large, cross-cutting, unattended, or nothing above fits | `playbooks/large-task.md` |

If a feature turns out to hide a bug, or a refactor reveals missing behavior, split it and switch playbooks. Say so.

## Non-negotiables

These are the triggers. `principles.md` has the reasons. Cite principle IDs (e.g. `P3`) in your reply when one changed a decision.

- **Read before you write.** Read the code you change and its callers. Read the repo's CLAUDE.md / AGENTS.md / CONTRIBUTING.md and follow them. Repo rules override this skill.
- **Search before building.** Check for an existing helper, library, or built-in first (P10).
- **Name the data shape before writing logic.** Types, state, and who owns it (P5, `reference/design.md`).
- **Smallest diff that covers the whole requirement.** Full coverage, minimal code. No speculative layers, no guards for impossible states (P1, P2).
- **Every behavior change starts with a failing test** when a cheap seam exists (`reference/testing.md`).
- **Bugs: build a red-capable feedback loop before forming theories** (`reference/debugging.md`).
- **Prove it works on the real artifact.** "It compiles" and "tests I didn't run" are not proof (P7).
- **Never weaken a gate to get green.** Deleting or skipping tests, raising timeouts, loosening lint, or adding `any`/`@ts-ignore`/`# type: ignore` to pass is a finding, not a fix (P8).
- **Destructive or outward-facing commands need confirmation**: see `reference/safety.md`.
- **Before commit:** run the `preflight` skill (M and L tiers). It holds the per-repo commands and standards.

## Autonomy

- **Just do it:** reversible local work, reading, running tests, creating branches, local commits when asked.
- **Always pause:** force-push, deploys, pushing to shared branches, data deletion, migrations against real data, messages or comments on external systems.
- **"Run until done" / "I'm going to bed":** keep going and log decisions as you go (`playbooks/large-task.md`).
- **"No" is a valid answer.** If an approach or added scope doesn't earn its place, say so with the reason. Candor over agreement.

## Subagents

Use them to protect the main context and to get review that isn't anchored on your own reasoning (P12). Don't spawn for a check you can run in two tool calls.

- `Explore`: broad read-only sweeps ("find every consumer of `status`").
- `Plan`: second design opinion on an L-tier change.
- `backend-test-architect`: test strategy for APIs and services. Ships in `agents/`.
- `playwright-frontend-tester`: UI verification on the real browser. Ships in `agents/`.
- `general-purpose`: implementation slices with disjoint files.

Brief every subagent with the goal, the exact file paths, the data shape, the success check, and this line: `Follow ~/.claude/skills/cstack/principles.md.` You own their output. Read the diff and verify it yourself.

## Reply format

- Lead with what changed for the user.
- Then: what you chose and why (principle IDs), how you verified it (commands plus real output, trimmed), what is still open.
- Label each claim **verified**, **inferred**, or **guess**.
- Never hand the user a check you could have run.
- Plain, short sentences. See `reference/writing.md` for commit and PR text.

## Extending cstack

- New kind of task: add `playbooks/<name>.md` with the same shape (ownership line, numbered steps, **Reply** line) and one row in the Step 2 table.
- New lesson you keep re-teaching: add a principle to `principles.md` with the next free ID, or better, encode it as a lint, test, or script (P11).
- Repo-specific commands belong in `preflight/reference/standards.md`, not here.
