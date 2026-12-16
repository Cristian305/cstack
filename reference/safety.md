# Safety reference

Adapted from gstack `careful`. Confirm with the user before running any of these, even in auto mode, unless they explicitly authorized it for this task.

| Category | Examples |
|---|---|
| Recursive or out-of-scope deletes | `rm -rf <non-scratch>`, `find -delete`, `rsync --delete` |
| Git history and work loss | `push --force` / `--force-with-lease`, deleting a remote branch, `reset --hard`, `checkout -- .`, `clean -fdx`, `stash drop`, `filter-branch` |
| Shared branches | pushing to `main`/`master`/`dev`/`release/*` |
| Databases | `DROP`, `TRUNCATE`, `DELETE`/`UPDATE` without `WHERE`, `prisma migrate reset`, `dropdb`, `FLUSHALL`, migrations against non-local DBs |
| Cloud and infra | `terraform apply/destroy`, `aws/gcloud/az ... delete`, `kubectl delete`, `docker system prune` |
| Outward-facing | deploys, publishing packages, PR or issue comments, chat messages, emails |

**Safe without asking:** deletes under `/tmp`, `$(mktemp)` dirs, caches, and build artifacts (`node_modules`, `dist`, `build`, `.next`, `.venv`, `__pycache__`). A path containing `..` is never scratch.

Before deleting or overwriting anything, look at what's there first.

To make this a hard stop instead of a convention, add permission `deny` or `ask` rules via the `update-config` skill.
