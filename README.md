# cstack

cstack is a skill for coding tasks that are bigger than a one-line edit. It works out what kind of task you've given it, scales the rigor to the size of the change, follows a fixed process for that kind of work, and doesn't call anything done until it has checked the real result.

## Install

```sh
git clone https://github.com/Cristian305/cstack.git
cd cstack
./install.sh
```

`install.sh` symlinks this repo to `~/.claude/skills/cstack`, so edits in the repo are live in Claude Code right away. Set `CLAUDE_SKILLS_DIR` to install somewhere else (for example a project's `.claude/skills`).

## Use

Type `/cstack <task>` in Claude Code, or just describe a non-trivial coding task. Claude picks up the skill from its description.

## How it works

1. **Frame** the goal, the smallest change, and a falsifiable "done" check.
2. **Pick a tier**: S, M, or L, based on blast radius.
3. **Pick a playbook** for the kind of task and follow it.
4. **Verify** on the real artifact and report with evidence.

## Layout

| Path | What it holds |
|---|---|
| `SKILL.md` | Entry point: the router, tiers, non-negotiables, reply format |
| `principles.md` | Numbered principles (`P1`–`P20`) that playbooks and replies cite |
| `playbooks/` | One process per task type: feature, bug fix, refactor, perf, investigate, plan, review, large task |
| `reference/` | Deeper guides the playbooks link to: debugging, testing, design, review checklist, safety, writing |
| `templates/` | Spec and PR templates |
| `scripts/check.sh` | Lint: frontmatter, cross-file links, and principle IDs |
| `.github/workflows/check.yml` | Runs the lint on every push and pull request |

## Contributing

- Run `./scripts/check.sh` before committing.
- New task type: add `playbooks/<name>.md` (ownership line, numbered steps, **Reply** line) and a row in the Step 2 table in `SKILL.md`.
- New principle: next free ID in `principles.md`. IDs are stable. Never renumber.

## Credits

See [CREDITS.md](CREDITS.md).
