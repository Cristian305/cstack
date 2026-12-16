# Refactor

**You own the contract.** The structure changes. The behavior does not. If you find a bug or a missing feature, split it out and ship the structural change first.

1. **Pin the behavior first.** Write characterization tests, snapshots, or an old-vs-new equivalence script that captures current behavior before anything moves. Typecheck and lint are not a pin.
2. **Name what is missing.** Which structure would delete branches or invalid states (P5, P13)? A reshape that only adds indirection does not ship.
3. **Name the target shape**: the module layout, types, and call graph if you built it today.
4. **Subtract first** (P2). Remove dead code, one-caller wrappers, redundant validation, and orphaned references, each as its own commit.
5. **Small, behavior-preserving steps**, keeping the pin green after each. For API reshapes, migrate every caller and delete the old API in the same wave (P15). Check renames against strings, config, docs, tests, and dynamic lookups, because grep on the identifier misses them.
6. **Prove equivalence** on the real artifact: the pin suite plus a smoke run. For large reshapes, diff old and new outputs over a recorded input set.
7. **Is it worth it?** If the diff doesn't reduce what a reader must hold in their head (layers, hidden state, files to touch per change), revert it.
8. Run `preflight`. Commits go in this order: subtraction, then reshape, then follow-on cleanup.

**Reply:** the structure that changed, the pin it was held against, the equivalence proof, the reader-load delta, and anything reverted. No new behavior.
