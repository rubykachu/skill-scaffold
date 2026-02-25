# AGENTS.md

This file provides guidance to AI coding agents working on the skill-scaffold codebase.

## Repository Overview

skill-scaffold is a **meta-skill** — a Cursor skill that generates other Cursor skills. Its mission is to make any software project AI-ready by scaffolding:

1. **AGENTS.md files** — convention guides that AI agents discover automatically when working in each directory
2. **Domain skills** — project-specific expertise (frontend, backend, test, devops) generated from codebase analysis
3. **Workflow skills** — coordinators that route tasks to the right domain skills (apply, reviewer, pr-description)
4. **Prebuilt skills** — universal skills that work on any project (brainstorming, multi-agent-brainstorming, agents-md-generator)

The end goal: after running skill-scaffold on a project, AI agents can implement features, review code, and write PR descriptions that match the project's actual conventions — without being told each time.

## Architecture

All source lives under `skills/skill-scaffold/`. The project is entirely Markdown and Bash — no compiled code.

```
skills/skill-scaffold/
├── SKILL.md                          # Orchestration brain — command routing, flows, validation
├── README.md                         # User-facing guide
├── scripts/
│   ├── init-cursorignore.sh          # Creates empty .cursorignore (agent populates it)
│   └── deploy-prebuilt.sh            # Copies references/skills/* to project's .cursor/skills/
├── references/skills/                # Prebuilt skills — deploy-prebuilt.sh renames to SKILL.md on copy
│   ├── brainstorming/SKILL.template.md
│   ├── multi-agent-brainstorming/SKILL.template.md
│   └── agents-md-generator/SKILL.template.md
└── templates/                        # Template skills — filled with codebase context
    ├── frontend/
    │   ├── SKILL.template.md
    │   └── RESOLUTION.md
    ├── backend/
    │   ├── SKILL.template.md
    │   └── RESOLUTION.md
    ├── test/
    │   ├── SKILL.template.md
    │   └── RESOLUTION.md
    ├── devops/
    │   ├── SKILL.template.md
    │   └── RESOLUTION.md
    ├── apply/
    │   ├── SKILL.template.md
    │   └── RESOLUTION.md
    ├── reviewer/
    │   ├── SKILL.template.md
    │   └── RESOLUTION.md
    └── pr-description/
        ├── SKILL.template.md
        └── RESOLUTION.md
```

### Key Files

- **`SKILL.md`** — The central orchestration file. Contains command routing (`--init`, `--agents`, `--skills`, `--update`), the full workflow for each command, the skill catalog, codebase detection logic, generation rules, and validation checklists. This is the file the AI agent reads to understand what to do.
- **`scripts/`** — Shell scripts for operations that require filesystem access (creating `.cursorignore`, copying prebuilt skills). The agent calls these via `bash`.
- **`references/skills/`** — Prebuilt skills stored as `SKILL.template.md` to avoid AI agents mistaking them as active skills in this repo. `deploy-prebuilt.sh` renames them to `SKILL.md` when copying to target projects. These need no codebase analysis and work universally.
- **`templates/`** — Template skills that are filled with project-specific context. Each template folder contains a pair of files (see Template System below).

## Template System

Each template skill consists of two files:

### `SKILL.template.md`

A standard SKILL.md file with `{{PLACEHOLDER}}` markers where project-specific content goes. It has YAML frontmatter, purpose, sections — everything a final skill has, but with holes.

Example from `templates/frontend/SKILL.template.md`:
```markdown
## Stack

{{STACK_SUMMARY}}

## Architecture

{{ARCHITECTURE_OVERVIEW}}
```

### `RESOLUTION.md`

Rules for how to fill each placeholder. Three types of resolutions:

1. **Simple substitutions** — direct value replacement (e.g., `{{DATE}}` → current date)
2. **Contextual sections** — require codebase analysis to fill (e.g., `{{STACK_SUMMARY}}` → read `package.json` and generate a technology table)
3. **Detection-dependent** — require reading specific files or AGENTS.md modules (e.g., `{{COMPONENT_PATTERNS}}` → sample 3-5 component files and extract patterns)

The agent reads both files, analyzes the target project, fills all placeholders, and writes the result to `.cursor/skills/{skill-name}/SKILL.md` in the target project.

### Generation Flow (per skill)

1. Read `templates/{skill-id}/SKILL.template.md`
2. Read `templates/{skill-id}/RESOLUTION.md`
3. For domain skills: read relevant AGENTS.md and sample files from the target project
4. Replace every `{{PLACEHOLDER}}` following RESOLUTION.md rules
5. Write to `{project}/.cursor/skills/{skill-name}/SKILL.md`

## Skill Categories

### Prebuilt (universal)

Copied as-is from `references/skills/`. No codebase analysis needed.

| Skill | Purpose |
|-------|---------|
| `brainstorming` | Structured ideation before implementation. One question at a time, decision log. |
| `multi-agent-brainstorming` | Multi-agent design review with 5 roles (Designer, Skeptic, Guardian, Advocate, Integrator). |
| `agents-md-generator` | Analyzes codebase and generates hierarchical AGENTS.md files. |

### Domain (project-specific)

Generated from templates. Each captures the conventions and patterns of one technical domain.

| Skill | Template | Generated when |
|-------|----------|---------------|
| `frontend` | `templates/frontend/` | Project has a frontend framework |
| `backend` | `templates/backend/` | Project has a backend framework |
| `test` | `templates/test/` | Project has test files |
| `devops` | `templates/devops/` | Project has CI/CD, Docker, or IaC files |

### Workflow (coordinators)

Generated from templates. These don't contain domain knowledge — they route to domain skills.

| Skill | Template | Purpose |
|-------|----------|---------|
| `apply` | `templates/apply/` | Routes implementation tasks to the right domain skills |
| `reviewer` | `templates/reviewer/` | Multi-perspective code review using domain skills |
| `pr-description` | `templates/pr-description/` | Generates PR description from git changes |

### Generation Order

Domain skills must be generated before workflow skills (workflow skills reference them):

```
1. frontend     (if applicable)
2. backend      (if applicable)
3. test         (if applicable)
4. devops       (if applicable)
5. apply        (references domain skills)
6. reviewer     (references domain skills + multi-agent-brainstorming)
7. pr-description
```

## Command Routing

| Command | Action |
|---------|--------|
| `/skill-scaffold --init` | Create `.cursorignore` + deploy prebuilt skills |
| `/skill-scaffold --agents` | Delegate to @agents-md-generator skill to create AGENTS.md files |
| `/skill-scaffold --skills` | Detect → Select → Generate → Validate → Summarize |
| `/skill-scaffold --new <desc>` | Create new skill template (SKILL.template.md + RESOLUTION.md) in `templates/` |
| `/skill-scaffold --update` | Reload SKILL.md (instant, no plan.md) |
| `/skill-scaffold --update <skill>` | Regenerate one skill (ad-hoc, no plan.md) |
| `/skill-scaffold` (no args) | Show help, do nothing |

## Key Conventions

### Progress Tracking

Both `--init` and `--skills` create plan files in `$HOME/.cursor/plans/` (e.g., `skill_scaffold_init_{hash}.plan.md`). This enables context recovery if the agent session is interrupted.

### Zero Fabrication

Every rule in a generated skill must trace back to actual code or an AGENTS.md file in the target project. Never invent conventions.

### Smart Context Loading

Do NOT bulk-read all AGENTS.md files upfront. Read the root AGENTS.md to get an overview. Read module-level AGENTS.md files on-demand only when generating the relevant domain skill.

### Write-First

Generate and write all skill files directly. Do not ask for confirmation per skill. The user reviews after all skills are created.

### Sequential Processing

Generate one skill at a time. Read template, fill, write, release context, then move to the next. This manages the context window.

### No Hardcoded Names

Generated skills use "this project" or "the codebase" — never reference a specific project name.

## Adding New Prebuilt Skills

1. Create a folder under `references/skills/{skill-name}/`
2. Add `SKILL.template.md` with standard frontmatter (name, description, version, platforms, category, tags, risk)
3. The skill will be automatically copied by `deploy-prebuilt.sh` on next `--init`

## Adding New Template Skills

1. Create `templates/{skill-name}/SKILL.template.md` with `{{PLACEHOLDER}}` markers
2. Create `templates/{skill-name}/RESOLUTION.md` with filling rules for each placeholder
3. Add an entry to the Skill Catalog section in `SKILL.md` (domain or workflow table)
4. If it's a workflow skill, ensure it's generated after domain skills (update generation order)

## File Naming Conventions

- `SKILL.md` — always uppercase, the standard skill definition filename (used in target projects)
- `SKILL.template.md` — used for both domain/workflow templates (with `{{PLACEHOLDER}}` markers) and prebuilt skills (to avoid AI confusion in this repo; renamed to `SKILL.md` on deploy)
- `RESOLUTION.md` — placeholder filling rules, paired with each template
- Scripts use `kebab-case.sh`
- Skill directories use `kebab-case`

## Vision

skill-scaffold aims to be the standard way to make any software project AI-ready. The roadmap:

- **Current:** Generate Cursor skills and AGENTS.md for frontend/backend/fullstack projects
- **Next:** Support more domains (mobile, data, ML), more platforms (Claude Code, Codex, Copilot), community-contributed templates
- **Long-term:** A universal skill ecosystem where projects can share and compose skills, and AI agents can work on any project with full context from day one
