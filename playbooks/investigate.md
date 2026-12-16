# Investigation

**You own the answer.** Read-only. The output is a cited explanation or a recommendation, not a code change.

1. Trace the code the question is about. For broad sweeps across many files, send an `Explore` subagent with a narrow question and keep only its conclusion (P12).
2. For "why is it like this" questions, read history too: `git log -L` or `git log -S <symbol>`, blame on the key lines, and linked PRs or issues.
3. Get the one or two load-bearing facts as far down this ladder as is cheap, and say where each stopped:
   1. Asserted (worthless alone)
   2. Pointed at a real `file:line`
   3. Walked the path step by step
   4. Ran a script or test against the real code
   5. Reproduced in the running app
4. Write the output with these sections: **Overview**, **How it works**, **Where things live** (`file:line`), **Gotchas**. If it is a decision between options, use a tradeoffs table and give a recommendation.

If the investigation turns into a change, stop and re-route to `bug-fix.md` or `feature.md`.

**Reply:** the investigation output. For "are we sure?" give your real judgment with evidence, and push back if the premise is wrong.
