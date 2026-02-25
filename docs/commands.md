# Commands Reference

## Setup commands

| Command | What it does |
|---------|-------------|
| `/skill-scaffold --init` | Creates `.cursorignore` + deploys 3 prebuilt skills. Run once per project. |
| `/skill-scaffold --agents` | Analyzes codebase and generates AGENTS.md convention files. |
| `/skill-scaffold --skills` | Detects stack, generates domain and workflow skills tailored to your project. |

## Maintenance commands

| Command | What it does |
|---------|-------------|
| `/skill-scaffold --update` | Reloads skill-scaffold after you pull a new version. |
| `/skill-scaffold --update <skill>` | Re-analyzes and regenerates one skill (e.g., `frontend`, `test`, `reviewer`). |
| `/skill-scaffold --new <description>` | Creates a new skill template from your description. |

## Skill commands (after setup)

| Command | What it does |
|---------|-------------|
| `/apply <task>` | Implement a feature — routes to the right domain skills. |
| `/reviewer` | Multi-perspective code review using domain expertise. |
| `/pr-description` | Generate PR title, description, and commit message from git diff. |
| `/brainstorming` | Structured ideation before coding. |

## Help

```
/skill-scaffold
```

Shows all available commands without executing anything.
