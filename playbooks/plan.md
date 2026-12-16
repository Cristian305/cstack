# Plan

**You own the design, not the code.** Do not implement during this playbook unless asked. The output is a plan or spec the user can approve.

## 1. Scope challenge (mandatory on L tier)

Answer each with evidence (`file:line`), not assumptions:

- **What already exists?** Find helpers, libraries, services, or prior partial work that solve each sub-problem (P10).
- **Minimum change?** What achieves the goal with the fewest moving parts? What can be deferred without blocking it?
- **Complexity count.** Count the changed files and the new modules, services, or tables. At **8+ files or 2+ new services**, propose cuts or a phased split and ask before continuing.
- **Premises.** List every assumption the plan depends on and mark each **verified** (with evidence) or **unverified**. Verify the cheap ones now.
- **One-way doors.** Schema changes, public API, data migrations, auth. Each gets an explicit rollback or migration note.

## 2. Design

- Name the data shape and the owner of each piece of state (P5, P6).
- Sketch **two** shapes for anything crossing a boundary and compare them on interface size, state ownership, and testability (`../reference/design.md`). For contested designs, have a `Plan` subagent design independently from the requirements alone, then compare.
- Pick test seams: as few as possible, as high as possible.

## 3. Write it

Use `../templates/spec.md`. Required sections are **What already exists**, **NOT in scope**, **Failure modes** (what happens on timeout, bad input, partial failure, or concurrent writes), and **Implementation units**. Units are ordered riskiest-unknown first, and each ends in a check (P17).

## 4. Interview (optional)

If the user wants to stress-test the plan, ask one question at a time, each with your recommended answer. Look up facts in the code instead of asking. Stop when the remaining questions would not change the plan.

**Reply:** the plan, the scope challenge results, the unverified premises, and the decisions the user needs to make.
