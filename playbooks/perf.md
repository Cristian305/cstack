# Perf

**You own the measurement.** Every fix ties to a number. Measure first. Don't read source instead of measuring.

1. **Baseline.** Capture a reproducible measurement on a realistic input: a timing harness, profiler, `EXPLAIN ANALYZE`, a bundle analyzer, or a load test. Record the environment, input size, warm or cold state, and the number of runs (P18).
2. **Find the limit.** Profile to locate where the time or memory actually goes. Don't claim a ceiling you haven't hit.
3. **Apply the mantras in order, cheapest first.** Stop when one meets the target.
   1. Don't do it (the result is unused).
   2. Don't do it again (cache or memoize).
   3. Do less (batch, paginate, select fewer columns, fix N+1).
   4. Do it later (lazy, deferred).
   5. Do it when they're not looking (background, prefetch).
   6. Do it concurrently.
   7. Do it cheaper (better algorithm or data structure).
4. **One change per measurement** (P17). Keep a change only if the number moved beyond noise. Revert it otherwise.
5. **After-measurement** under identical conditions. Check you didn't break correctness by running the test suite.
6. Run `preflight`. Cite the numbers in the commit or PR.

**Reply:** the baseline, the after value, the delta, the runs and conditions, what limited it, and what was tried and reverted.
