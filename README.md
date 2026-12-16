# cstack

[![check](https://github.com/Cristian305/cstack/actions/workflows/check.yml/badge.svg)](https://github.com/Cristian305/cstack/actions/workflows/check.yml)

cstack is a skill for coding tasks that are bigger than a one-line edit. It works out what kind of task you've given it, scales the rigor to the size of the change, follows a fixed process for that kind of work, and doesn't call anything done until it has checked the real result.

## Install

```sh
git clone https://github.com/Cristian305/cstack.git
cd cstack
./install.sh
```

`install.sh` symlinks the repo to `~/.claude/skills/cstack` and each file in `agents/` to `~/.claude/agents/`, so edits in the repo are live in Claude Code right away. It never replaces a real file that's already there. Set `CLAUDE_DIR` to install into another `.claude` folder, such as a project's.

To update, `git pull` in the repo. The symlink means there's nothing to reinstall.

## Use

Type `/cstack <task>` in Claude Code, or just describe a non-trivial coding task. Claude picks up the skill from its description.

Examples:

```
/cstack fix the flaky login test
/cstack add pagination to the /orders endpoint
/cstack review this branch before I merge it
```

## How it works

1. **Frame** the goal, the smallest change, and a falsifiable "done" check.
2. **Pick a tier** based on blast radius:
   - **S**: one file or a few local lines. Light process.
   - **M**: several files in one subsystem. Full playbook plus a design pass.
   - **L**: 8+ files, new modules, schema or API changes, or unattended runs. Plan first, then build in verifiable units.
3. **Pick a playbook** for the kind of task and follow it: investigate, bug fix, feature, refactor, perf, plan, review, or large task.
4. **Verify** on the real artifact and report with evidence. Every claim is labeled verified, inferred, or guess.

Repo rules (CLAUDE.md, AGENTS.md, CONTRIBUTING.md) always override the skill.

## Requirements

cstack runs in Claude Code. `install.sh` sets up the skill and its agents. One part points at something this repo does not include yet:

- The `preflight` skill, run before commits on M and L tasks, holds per-repo commands and standards. It isn't part of this repo yet.

## Layout

| Path | What it holds |
|---|---|
| `SKILL.md` | Entry point: the router, tiers, non-negotiables, reply format |
| `principles.md` | Numbered principles (`P1`–`P20`) that playbooks and replies cite |
| `playbooks/` | One process per task type: feature, bug fix, refactor, perf, investigate, plan, review, large task |
| `reference/` | Deeper guides the playbooks link to: debugging, testing, design, review checklist, safety, writing |
| `templates/` | Spec and PR templates |
| `agents/` | Subagents the skill delegates to: `backend-test-architect` and `playwright-frontend-tester` |
| `scripts/check.sh` | Lint: frontmatter, cross-file links, principle IDs, and agent definitions |
| `.github/workflows/check.yml` | Runs the lint on every push and pull request |

## Contributing

`main` is protected: no force-pushes or deletion, and changes land through a pull request that passes the `check` workflow.

1. Branch off `main`.
2. Make the change and run `./scripts/check.sh`.
3. Open a pull request. CI runs the same check.

Conventions:

- New task type: add `playbooks/<name>.md` (ownership line, numbered steps, **Reply** line) and a row in the Step 2 table in `SKILL.md`.
- New principle: next free ID in `principles.md`. IDs are stable. Never renumber.

## License

MIT. See [LICENSE](LICENSE), which also carries the notices for the MIT-licensed projects cstack adapts. [CREDITS.md](CREDITS.md) says what came from each.
