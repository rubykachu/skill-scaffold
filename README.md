# skill-scaffold

A meta-skill for Cursor that generates project-specific AI skills from your codebase. Install once, and your AI agent learns your project's conventions, patterns, and workflows.

## What is this?

Most AI coding agents start from zero context every time. They don't know your project structure, your naming conventions, or how you prefer to write tests. **skill-scaffold** fixes that.

It's a Cursor skill that creates other skills. It analyzes your codebase and generates a set of tailored skills that teach the AI agent how your project works — what stack you use, how components are structured, how to write tests, how to review code, and more.

After setup, instead of explaining your project every chat session, you just say `/apply implement the login page` and the AI already knows your patterns.

## What You'll Have

After running the 3-step setup, your project will look like this:

```
your-project/ [AGENTS.md]
├── .cursor/
│   └── skills/
│       ├── agents-md-generator/       [SKILL.md]
│       ├── apply/                     [SKILL.md]
│       ├── backend/                   [SKILL.md]
│       ├── brainstorming/             [SKILL.md]
│       ├── devops/                    [SKILL.md]
│       ├── frontend/                  [SKILL.md]
│       ├── multi-agent-brainstorming/ [SKILL.md]
│       ├── pr-description/            [SKILL.md]
│       ├── reviewer/                  [SKILL.md]
│       └── test/                      [SKILL.md]
├── src/
│   ├── components/                    [AGENTS.md]
│   ├── services/                      [AGENTS.md]
│   ├── hooks/                         [AGENTS.md]
│   ├── utils/                         [AGENTS.md]
│   └── ...
└── ...
```

**What each file does:**

- **AGENTS.md** — Convention guides that describe your project's patterns, naming rules, and architecture in each directory
- **SKILL.md** — AI skills that reference AGENTS.md and provide specialized capabilities (implementation, review, brainstorming, etc.)

The AI reads AGENTS.md files to understand your conventions, then uses skills to perform tasks that match your project's standards.

## Installation

Copy the `skills/skill-scaffold` folder into your project:

```bash
cp -r skills/skill-scaffold /path/to/your-project/.cursor/skills/skill-scaffold
```

After installation, the skill lives at `.cursor/skills/skill-scaffold/` in your project.

## Getting Started

Open Cursor in your project and run these 3 commands in chat, one at a time:

```
1. /skill-scaffold --init       ← setup foundation
2. /agents-md-generator         ← create convention files
3. /skill-scaffold --start      ← generate project-specific skills
```

### Step 1 — Initialize

```
/skill-scaffold --init
```

This sets up the foundation:
- Creates a `.cursorignore` file to keep sensitive and noisy files out of AI context
- Deploys 3 prebuilt skills (brainstorming, multi-agent brainstorming, AGENTS.md generator)

### Step 2 — Generate AGENTS.md

```
/agents-md-generator
```

This is where the AI reads your codebase and creates `AGENTS.md` convention files — a root file plus module-level files in your source directories. These files describe your project's architecture, conventions, and patterns in a format AI agents can understand.

This step matters because Step 3 uses these files as context to generate accurate, project-specific skills.

### Step 3 — Generate skills

```
/skill-scaffold --start
```

The AI detects your stack, asks which skills you want, then generates them. You'll get domain skills (frontend, backend, test, devops) and workflow skills (apply, reviewer, pr-description) — all tailored to your project.

That's it. Your project is now AI-ready.

## Example Chat

Here's what a typical setup session looks like:

### Initializing a new project

> **You:** `/skill-scaffold --init`
>
> **AI:** Starting init... Created `.cursorignore`. Deployed 3 prebuilt skills (brainstorming, multi-agent-brainstorming, agents-md-generator). Init complete.

> **You:** `/agents-md-generator`
>
> **AI:** Analyzing codebase... Detected Next.js frontend + Express backend. Created `AGENTS.md` at root, `src/components/AGENTS.md`, `src/services/AGENTS.md`, `server/AGENTS.md`. Does this look correct?

> **You:** Looks good.

> **You:** `/skill-scaffold --start`
>
> **AI:** Detected: Fullstack (Next.js + Express + PostgreSQL). Recommending: frontend, backend, test, apply, reviewer, pr-description. Generate all?

> **You:** Yes, all.
>
> **AI:** Generated 6 skills. Summary: ...

### Using skills after setup

> **You:** `/apply add a user settings page with email preferences`
>
> **AI:** *(routes to @frontend, follows your component patterns, uses your styling conventions)*

> **You:** `/reviewer`
>
> **AI:** *(reviews your changes from frontend, backend, and test perspectives)*

> **You:** `/pr-description`
>
> **AI:** *(generates PR description from your git diff, fills your PR template)*

### Updating a skill later

> **You:** `/skill-scaffold --update frontend`
>
> **AI:** Re-analyzing frontend... Regenerated `.cursor/skills/frontend/SKILL.md` with updated patterns.

## Skills Overview

After setup, you'll have these skills available:

**Prebuilt skills** — universal, work on any project:

| Skill | Purpose | Trigger |
|-------|---------|---------|
| brainstorming | Structured ideation with guided Q&A before coding | `/brainstorming` |
| multi-agent-brainstorming | Multi-perspective design review (5 roles: Designer, Skeptic, Guardian, Advocate, Integrator) | *(escalated from brainstorming)* |
| agents-md-generator | Analyze codebase and generate/update AGENTS.md convention files | `/agents-md-generator` |

**Domain skills** — generated from your codebase:

| Skill | Purpose | Generated when |
|-------|---------|---------------|
| frontend | Frontend patterns, components, styling, routing, state management | Project has a frontend |
| backend | API patterns, data layer, auth, error handling, business logic | Project has a backend |
| test | Test framework, file structure, factories, mocking, assertions | Project has tests |
| devops | CI/CD, deployment, infrastructure, monitoring patterns | Project has DevOps config |

**Workflow skills** — coordinate domain skills:

| Skill | Purpose | Trigger |
|-------|---------|---------|
| apply | Routes implementation tasks to the right domain skills | `/apply` |
| reviewer | Multi-perspective code review using domain expertise, escalates to multi-agent-brainstorming for high-risk changes | `/reviewer` |
| pr-description | Generates PR description from git changes, fills PR template | `/pr-description` |

## How Skills Connect

```
/brainstorming ──escalate──→ /multi-agent-brainstorming

/apply ──routes to──→ /frontend, /backend, /test, /devops

/reviewer ──references──→ /frontend, /backend, /test, /devops
/reviewer ──escalate──→ /multi-agent-brainstorming (high-risk changes)
```

## Updating Skills

### When skill-scaffold itself gets updated

Pull the latest version, then reload:

```
/skill-scaffold --update
```

This re-reads the updated SKILL.md so the AI picks up new templates, prebuilt skills, or workflow changes.

### When your codebase changes

If you've added new modules, refactored your architecture, or updated AGENTS.md, regenerate specific skills:

```
/skill-scaffold --update frontend
/skill-scaffold --update test
/skill-scaffold --update reviewer
```

Each command re-analyzes the relevant parts of your codebase and regenerates that skill. No need to re-run the full setup.

### When to update

- You added a major new module or changed your project structure
- You updated your AGENTS.md files
- A domain skill feels outdated or doesn't match your current patterns
- You want to generate a skill you skipped during initial setup (e.g., `test` or `devops`)

## Progress Tracking

Both `--init` and `--start` create plan files in `$HOME/.cursor/plans/` that track progress. If your AI session gets interrupted mid-setup, just re-run the same command — it picks up where it left off.

## Commands Reference

| Command | Purpose | What it does |
|---------|---------|-------------|
| `/skill-scaffold --init` | First-time setup | Creates `.cursorignore` + deploys 3 prebuilt skills |
| `/skill-scaffold --start` | Generate project skills | Detects stack, generates domain and workflow skills |
| `/skill-scaffold --update` | Reload orchestrator | Re-reads SKILL.md after skill-scaffold was updated |
| `/skill-scaffold --update <skill>` | Regenerate one skill | Re-analyzes and regenerates a specific skill (e.g., `frontend`, `test`) |
| `/agents-md-generator` | Create convention files | Analyzes codebase and generates AGENTS.md files |

## License

MIT
