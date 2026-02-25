# Available Skills

After setup, your project will have 3 types of skills.

## Prebuilt Skills

These are universal — they work on any project without codebase analysis.

| Skill | What it does | How to use |
|-------|-------------|------------|
| **brainstorming** | Guided Q&A before coding. One question at a time, builds a decision log, prevents jumping to implementation too early. | `/brainstorming` |
| **multi-agent-brainstorming** | 5-role design review (Designer, Skeptic, Guardian, Advocate, Integrator) for high-risk decisions. | Escalated from `/brainstorming` automatically |
| **agents-md-generator** | Analyzes codebase and creates/updates AGENTS.md convention files. | `/skill-scaffold --agents` |

## Domain Skills

Generated from your codebase. Each captures the actual patterns and conventions of one technical domain.

| Skill | What it does | Generated when |
|-------|-------------|----------------|
| **frontend** | Your component patterns, styling conventions, routing, state management, module structure. | Project has a frontend framework |
| **backend** | Your API patterns, data layer, auth flow, error handling, business logic conventions. | Project has a backend framework |
| **test** | Your test framework, file naming, directory structure, factories, mocking patterns, assertions. | Project has tests |
| **devops** | Your CI/CD pipelines, deployment patterns, infrastructure-as-code, monitoring setup. | Project has DevOps config |

These skills are project-specific. A `frontend` skill generated for a Vue project will be completely different from one generated for a React project.

## Workflow Skills

These don't contain domain knowledge themselves — they coordinate domain skills.

| Skill | What it does | How to use |
|-------|-------------|------------|
| **apply** | Routes implementation tasks to the right domain skills. You say "add a settings page" and it knows to use `@frontend` patterns + `@test` conventions. | `/apply <task>` |
| **reviewer** | Reviews your code from multiple perspectives (frontend, backend, test) using domain skills. Escalates to multi-agent-brainstorming for high-risk changes. | `/reviewer` |
| **pr-description** | Reads your git diff and generates a PR title, description, and commit message. Fills your PR template if one exists. | `/pr-description` |

## How They Connect

```
/brainstorming ──escalate──→ /multi-agent-brainstorming

/apply ──routes to──→ /frontend, /backend, /test, /devops

/reviewer ──references──→ /frontend, /backend, /test, /devops
/reviewer ──escalate──→ /multi-agent-brainstorming (high-risk changes)
```

## Which Skills Will I Get?

Depends on your project type:

| Project type | Domain skills | Workflow skills |
|-------------|---------------|-----------------|
| Frontend only | frontend, test | apply, reviewer, pr-description |
| Backend only | backend, test | apply, reviewer, pr-description |
| Fullstack | frontend, backend, test | apply, reviewer, pr-description |
| + DevOps detected | + devops | — |

During `--skills`, the AI recommends based on what it detects. You can accept all or pick specific ones.
