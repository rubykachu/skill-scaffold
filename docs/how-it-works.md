# How It Works

## Two types of files

skill-scaffold creates two types of files in your project:

**AGENTS.md** — Convention files placed in each directory. They describe naming rules, patterns, module structure, do's and don'ts. The AI reads the relevant AGENTS.md before working in that directory.

**SKILL.md** — Skill files placed in `.cursor/skills/`. Each skill gives the AI a specialized capability (implement, review, write PR descriptions). Skills reference AGENTS.md files for project-specific context.

## The template system

Skills are generated from templates. Each template consists of two files:

- `SKILL.template.md` — The skill structure with `{{PLACEHOLDER}}` markers where project-specific content goes
- `RESOLUTION.md` — Rules for how to fill each placeholder (what files to read, what patterns to detect)

When you run `--skills`, the AI reads your codebase, fills the placeholders, and writes the final `SKILL.md`.

Example placeholder from the frontend template:

```
## Stack
{{STACK_SUMMARY}}
```

The RESOLUTION.md says: read `package.json`, detect framework/CSS/state management, generate a technology table. The AI fills `{{STACK_SUMMARY}}` with your actual stack.

## Skill categories

**Prebuilt** — Universal skills copied as-is. No codebase analysis needed. Examples: brainstorming, multi-agent-brainstorming, agents-md-generator.

**Domain** — Generated from templates + codebase analysis. Each captures one technical domain's conventions. Examples: frontend, backend, test, devops.

**Workflow** — Generated from templates. Don't contain domain knowledge themselves — they reference domain skills. Examples: apply (routes to domains), reviewer (reviews from multiple perspectives), pr-description.

## Generation order

Domain skills are generated before workflow skills because workflow skills reference them:

```
1. frontend  →  2. backend  →  3. test  →  4. devops
                        ↓
5. apply  →  6. reviewer  →  7. pr-description
```

## Key principles

- **Zero fabrication** — Every rule comes from actual code or AGENTS.md, never invented
- **Smart context** — Only reads AGENTS.md when needed, not all at once
- **Write-first** — Generates all files directly, user reviews afterward
- **Sequential** — One skill at a time to manage context window
- **Non-destructive** — Never overwrites without asking

## Project structure

```
skills/skill-scaffold/
├── SKILL.md                     ← orchestration logic
├── scripts/
│   ├── deploy-prebuilt.sh       ← copies prebuilt skills
│   └── init-cursorignore.sh     ← creates .cursorignore
├── references/skills/           ← prebuilt skills (copied as-is)
│   ├── brainstorming/
│   ├── multi-agent-brainstorming/
│   └── agents-md-generator/
└── templates/                   ← skill templates (filled with context)
    ├── frontend/
    ├── backend/
    ├── test/
    ├── devops/
    ├── apply/
    ├── reviewer/
    └── pr-description/
```
