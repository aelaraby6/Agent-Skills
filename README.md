# agent-skills

A personal collection of reusable agent skills. Each skill is a folder with a `SKILL.md` file that teaches an AI coding agent how to do one kind of task well. Write them once, use them in every project and with every agent that supports the format.

Works with:
- Claude Code
- Antigravity (IDE and CLI)
- OpenCode

## Skills

### General
| Skill | Use it when you want to... |
| --- | --- |
| `code-review` | Review code, a diff, or a pull request |
| `commit-and-pr` | Write commit messages and PR descriptions |
| `write-tests` | Add tests that follow the project's style |
| `docs-writer` | Write a README, API docs, or comments |
| `security-audit` | Check for secrets, injection, and risky dependencies |

### Backend
| Skill | Use it when you want to... |
| --- | --- |
| `api-design` | Design or review API endpoints |
| `db-migrations` | Change a schema safely |
| `query-optimization` | Fix slow queries and N+1 problems |
| `error-handling-logging` | Improve error handling and logs |
| `auth-review` | Review authentication and authorization |
| `dockerize` | Containerize a service |

## Install

```bash
git clone https://github.com/USERNAME/agent-skills.git
cd agent-skills
chmod +x install.sh
./install.sh
```

This links every skill into the folders your agents read. Because they are symlinks, editing a skill here updates it everywhere.

### Options

```bash
./install.sh                                   # global: Claude Code + Antigravity
./install.sh --agents claude,antigravity,opencode
./install.sh --project                         # link into the current project only
./install.sh --uninstall                       # remove the links this script created
```

### Where skills are linked

| Agent | Global | Project |
| --- | --- | --- |
| Claude Code | `~/.claude/skills/` | `.claude/skills/` |
| Antigravity | `~/.gemini/config/skills/` | `.agents/skills/` |
| OpenCode | `~/.config/opencode/skills/` | `.opencode/skills/` |

OpenCode also reads `~/.claude/skills/` and `.claude/skills/`, so if you use Claude Code you do not need to link OpenCode separately. Linking both can show the same skill twice.

These paths may change as the tools evolve. If a skill does not show up, check the agent's own docs and restart the session.

On Windows, run the script from WSL or Git Bash.

## Add a new skill

1. Create `skills/<skill-name>/SKILL.md`.
2. Add a header with `name` and `description`, then the instructions:

```markdown
---
name: my-skill
description: Use when the user asks to ... (be specific about when it applies)
---

# My Skill

1. Step one
2. Step two
```

3. Run `./install.sh` again.

### Rules for good skills

- The folder name must match `name`: lowercase letters, numbers, and single hyphens.
- The `description` decides when the skill is used, so make it specific.
- One skill, one job.
- Avoid depending on features of a single tool, so the skill works in any agent.
- Optional helper files go in `scripts/` and `references/`.

## Structure

```
agent-skills/
├── README.md
├── AGENTS.md
├── install.sh
└── skills/
    └── <skill-name>/
        ├── SKILL.md
        ├── scripts/        (optional)
        └── references/     (optional)
```

## License

MIT