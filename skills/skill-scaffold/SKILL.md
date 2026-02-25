---
name: skill-scaffold
description: "Generate project-level Cursor skills for any frontend/backend/fullstack project. Deploys prebuilt skills (brainstorming, multi-agent-brainstorming), generates domain skills (frontend, backend, devops), and workflow skills (apply, reviewer, pr-description) — all tailored to the detected stack and conventions. Use when setting up a new project or onboarding AI agents."
version: 1.0.0
created: 2026-02-08
updated: 2026-02-08
platforms: [cursor, claude-code]
category: meta
tags: [scaffolding, skills, setup, project, workflow, review, pr, domain]
risk: safe
---

# skill-scaffold

## Purpose

Set up a complete AI agent skill ecosystem for any project. Instead of manually writing framework-specific skills, this meta-skill:

1. **Deploys prebuilt skills** — ready-to-use skills that work across all projects (brainstorming, multi-agent-brainstorming)
2. **Generates domain skills** — expertise skills tailored to detected stack (frontend, backend, devops)
3. **Generates workflow skills** — coordinator skills that reference domain skills (apply, reviewer, pr-description)

## When to Use

- Setting up a new project with Cursor/Claude Code
- User says "scaffold skills", "create project skills", "setup skills", "/skill-scaffold"
- After running `--agents` and wanting workflow skills
- When onboarding a project that has no existing Cursor skills

---

## Command Routing

When user invokes `/skill-scaffold`, check for options:

### `/skill-scaffold --init`

First-time project setup. Agent runs these steps sequentially:

0. **MUST:** Create the `--init` plan file in `$HOME/.cursor/plans/` (see Progress Tracking section). If the plan file already exists with unchecked tasks, resume from the first `[ ]`.
1. Run `bash .cursor/skills/skill-scaffold/scripts/init-cursorignore.sh` to create empty `.cursorignore` → check `[x]` in plan
2. Agent analyzes the project and populates `.cursorignore` → check `[x]` in plan (see "Populating .cursorignore" section)
3. Run `bash .cursor/skills/skill-scaffold/scripts/deploy-prebuilt.sh` to copy prebuilt skills → check `[x]` in plan
4. Show summary of what was initialized → check `[x]` in plan
5. **Suggest next step:** "Next: run `/skill-scaffold --agents` to create AGENTS.md convention files for your project."

### `/skill-scaffold --agents`

Generate AGENTS.md convention files for the project. This delegates to the `agents-md-generator` prebuilt skill.

Agent MUST:
1. Read `.cursor/skills/agents-md-generator/SKILL.md` (deployed during `--init`)
2. Execute the agents-md-generator workflow as defined in that skill
3. If the skill is not found, suggest running `--init` first

This is equivalent to the old `/agents-md-generator` command, now unified under the `/skill-scaffold` namespace.

### `/skill-scaffold --skills`

Generate domain and workflow skills. This runs the full `--skills` workflow: Detect → Select → Generate → Validate → Summarize.

0. **MUST:** Create the `--skills` plan file in `$HOME/.cursor/plans/` (see Progress Tracking section). If the plan file already exists with unchecked tasks, resume from the first `[ ]`.

Prerequisite: `--init` should have been run already. If prebuilt skills are missing, suggest running `--init` first.

### `/skill-scaffold --update`

Re-read `SKILL.md` to pick up changes. Use when the skill-scaffold itself has been updated (new templates, new prebuilt skills, workflow changes).

Agent MUST:
1. Re-read `.cursor/skills/skill-scaffold/SKILL.md` in full
2. Confirm to user: "skill-scaffold reloaded (v{version}). Ready for commands."

No plan.md entry needed — this is an instant operation.

### `/skill-scaffold --update <skill_name>`

Generate, re-generate, or update a single skill. Use when:
- Adding a new skill from the catalog that wasn't generated during initial `--skills`
- A skill needs to reflect codebase changes (new modules, renamed files, updated conventions)
- AGENTS.md was updated and a domain skill is now stale
- User wants to regenerate a specific skill without re-running the full `--skills` flow

**Process:**

1. Validate `<skill_name>` exists in the Skill Catalog (domain or workflow skill)
2. Check if `.cursor/skills/<skill_name>/SKILL.md` already exists in the project
   - If exists → will be **updated** (overwrite with regenerated content)
   - If NOT exists → will be **created** (generate from template as new skill)
3. Re-detect project context (lightweight — only what's needed for this skill)
4. Read the template and resolution rules for `<skill_name>`
5. For domain skills: re-read relevant module AGENTS.md and sample files
6. For workflow skills: check which domain skills exist to update references
7. Generate and write the skill directly
8. **Suggest next step:** If a domain skill was updated and workflow skills (`apply`, `reviewer`) exist, suggest updating them too: "The `{skill}` domain skill was updated. You may also want to run `/skill-scaffold --update apply` and `/skill-scaffold --update reviewer` to keep workflow skills in sync."

No `plan.md` needed — this is an ad-hoc operation, not part of the setup workflow.

**Examples:**
```
/skill-scaffold --update test              # generate new test skill (not yet in project)
/skill-scaffold --update pr-description    # regenerate pr-description skill
/skill-scaffold --update frontend          # update frontend domain skill
/skill-scaffold --update reviewer          # update reviewer with current domain skills
```

### `/skill-scaffold --new <description>`

Create a new skill template. Use when:
- User wants to add a custom skill to the scaffold catalog
- User describes a new capability they want as a reusable skill

**Process:**

1. **Parse description** — Extract the skill's purpose from `<description>`. Determine:
   - `skill_name` — derive a kebab-case name from the description (e.g., "database migration helper" → `db-migration`)
   - `category` — classify as `domain`, `workflow`, or `utility`
   - `tags` — extract relevant keywords
2. **Clarify intent (3-5 questions)** — Ask targeted questions to reduce the gap between what the user imagines and what the agent will generate. Pick 3-5 from:

   | Question | Why it matters |
   |----------|---------------|
   | What problem does this skill solve? What does the agent do differently with it vs without it? | Separates "nice to have" from core purpose |
   | Who triggers this skill — the user directly, or another skill (like `apply` or `reviewer`)? | Determines `## When to Use` triggers and whether it's standalone or referenced |
   | What parts of this skill are universal vs project-specific? | Decides what stays static vs what becomes `{{PLACEHOLDER}}` |
   | Should this skill read specific files or conventions from the codebase? Which ones? | Shapes RESOLUTION.md detection rules |
   | Does this skill produce output (files, commands, text) or enforce rules (conventions, patterns)? | Determines skill structure — process-oriented vs convention-oriented |

   Ask all questions in a single message. **STOP. Wait for answers before proceeding.**

3. **Confirm scope** — Summarize the derived name, category, purpose, and key sections. Ask: "Create template `{skill_name}`? Any changes?"
4. **Analyze existing templates** — Read 1-2 existing templates from `templates/` that are closest in category to understand the structure and placeholder conventions
5. **Design placeholders** — Based on the skill's purpose and user's answers, determine which sections need `{{PLACEHOLDER}}` markers (codebase-dependent content) vs static content (works for any project)
6. **Create SKILL.template.md** — Write to `templates/{skill_name}/SKILL.template.md`:
   - YAML frontmatter with `{{DESCRIPTION}}`, `{{DATE}}`, and any skill-specific placeholder tags
   - `## Purpose` — clear, static description of what this skill does
   - `## When to Use` — trigger conditions
   - Skill-specific sections with `{{PLACEHOLDER}}` markers where content depends on codebase analysis
   - `## Key Principles` — behavioral rules for the skill
7. **Create RESOLUTION.md** — Write to `templates/{skill_name}/RESOLUTION.md`:
   - `# {Skill Title} — Placeholder Resolution Rules`
   - `## Simple Substitutions` — table of direct replacements (`{{DESCRIPTION}}`, `{{DATE}}`, etc.)
   - `## Contextual Sections` — for each `{{PLACEHOLDER}}`: what to detect, how to fill, what files to read
   - Each resolution must specify **how to detect** the information (which files to read, what patterns to look for)
8. **Add to Skill Catalog** — Append the new skill entry to the appropriate catalog table in this SKILL.md (Phase 3: Skill Catalog)
9. **Suggest next step:** "Template created at `templates/{skill_name}/`. Run `/skill-scaffold --update {skill_name}` to generate this skill for the current project."

No `plan.md` needed — this is an ad-hoc operation.

**Template conventions (MUST follow):**

- Frontmatter `description:` MUST use `"{{DESCRIPTION}}"` (filled by RESOLUTION.md)
- Frontmatter `created:` MUST use `{{DATE}}`
- Every `{{PLACEHOLDER}}` in the template MUST have a corresponding resolution entry in RESOLUTION.md
- RESOLUTION.md MUST specify detection method for each contextual placeholder ("How to detect: ...")
- Template MUST include `## Purpose` and `## When to Use` sections
- Keep templates under 300 lines
- Use `{{DO_RULES}}` and `{{DONT_RULES}}` for convention sections that vary per project
- Use `{{RELATED_FILES}}` for linking to other skills/AGENTS.md

**Examples:**
```
/skill-scaffold --new "database migration skill for managing schema changes"
/skill-scaffold --new "API documentation generator from code annotations"
/skill-scaffold --new "component generator following project patterns"
```

### `/skill-scaffold` (no option)

Do NOT execute anything. Show available actions:

```
skill-scaffold — Project initialization toolkit

Available commands:
  /skill-scaffold --init                First-time setup: .cursorignore + prebuilt skills
  /skill-scaffold --agents              Generate AGENTS.md convention files
  /skill-scaffold --skills              Generate domain & workflow skills for this project
  /skill-scaffold --new <description>   Create a new skill template
  /skill-scaffold --update              Reload skill-scaffold after changes
  /skill-scaffold --update <skill>      Regenerate a specific skill (e.g., pr-description)

Recommended workflow:
  1. /skill-scaffold --init           ← run once for new project
  2. /skill-scaffold --agents         ← create AGENTS.md convention files
  3. /skill-scaffold --skills         ← generate project-specific skills
```

---

## Folder Structure

```
.cursor/skills/skill-scaffold/
├── SKILL.md                                      # This file — orchestration logic
├── README.md                                     # User guide
├── scripts/
│   ├── deploy-prebuilt.sh                        # Copies references/skills/* to project
│   └── init-cursorignore.sh                      # Creates empty .cursorignore (Agent populates)
├── references/skills/                            # Prebuilt: copied as-is to .cursor/skills/
│   ├── brainstorming/SKILL.template.md           # Renamed to SKILL.md by deploy-prebuilt.sh
│   ├── multi-agent-brainstorming/SKILL.template.md
│   └── agents-md-generator/SKILL.template.md
├── templates/                                    # Generated: filled with codebase context
│   ├── frontend/
│   │   ├── SKILL.template.md
│   │   └── RESOLUTION.md
│   ├── backend/
│   │   ├── SKILL.template.md
│   │   └── RESOLUTION.md
│   ├── test/
│   │   ├── SKILL.template.md
│   │   └── RESOLUTION.md
│   ├── devops/
│   │   ├── SKILL.template.md
│   │   └── RESOLUTION.md
│   ├── apply/
│   │   ├── SKILL.template.md
│   │   └── RESOLUTION.md
│   ├── reviewer/
│   │   ├── SKILL.template.md
│   │   └── RESOLUTION.md
│   └── pr-description/
│       ├── SKILL.template.md
│       └── RESOLUTION.md
```

**Adding a new skill:** Create a folder under `templates/` or `references/skills/`, then add an entry to the Skill Catalog.

---

## Behavioral Mandate

1. **Progress Tracking (MUST)** — Before executing ANY phase, create a plan file in `$HOME/.cursor/plans/` with all tasks. Check `[x]` each task upon completion. This is non-negotiable — it enables context recovery if the session is interrupted.
2. **Zero-Fabrication** — Never invent conventions. Every rule traces back to actual code or AGENTS.md.
3. **Smart Context** — Only read AGENTS.md or convention files when you lack information. Bulk-loading wastes tokens and degrades output quality.
4. **Write-First, Review-Later** — Generate and write all skill files directly. Do NOT ask for confirmation per skill. User reviews and adjusts after all skills are created.
5. **Sequential Processing** — Generate one skill at a time. Release context before loading the next.
6. **No Hardcoded Project Names** — Generated skills use "this project", "the codebase" — never specific names.
7. **Single Responsibility** — Each skill has one clear role. Coordinators delegate, domain skills know patterns, prebuilts are universal.

---

## Progress Tracking (MUST)

**Before executing any work**, the agent MUST create a plan file in `$HOME/.cursor/plans/`. Each command (`--init`, `--skills`) gets its own plan file. If the agent's context is interrupted mid-execution, a new session reads this file to resume from the last unchecked task.

### Plan File Path

```
$HOME/.cursor/plans/skill_scaffold_{command}_{hash}.plan.md
```

- `{command}` — the command being run: `init` or `skills`
- `{hash}` — first 8 hex chars of the MD5 hash of `PROJECT_ROOT` path (ensures uniqueness per project)

Example: `$HOME/.cursor/plans/skill_scaffold_init_a1b2c3d4.plan.md`

### Deriving the Path

```bash
PLAN_DIR="$HOME/.cursor/plans"
PROJECT_HASH=$(echo -n "$PROJECT_ROOT" | md5 -q | head -c 8)  # macOS
# Linux: PROJECT_HASH=$(echo -n "$PROJECT_ROOT" | md5sum | head -c 8)
PLAN_FILE="$PLAN_DIR/skill_scaffold_${COMMAND}_${PROJECT_HASH}.plan.md"
```

### Rules

1. Write the plan file as the **very first action** — before running any script or analysis
2. Create the file with `cat >` if it doesn't exist. For `--skills`, **append** (`cat >>`) the Generate/Validate/Summarize phases after the Select phase completes
3. After completing each task, immediately update the file: `[ ]` → `[x]`
4. If the plan file already exists with unchecked tasks → **resume** from the first unchecked task (do not start over)

### How to Write

```bash
mkdir -p "$HOME/.cursor/plans"

# Create the plan file
cat > "$PLAN_FILE" << 'EOF'
(content)
EOF

# Append to existing plan (e.g., --skills appending Generate phase after Select)
cat >> "$PLAN_FILE" << 'EOF'
(content)
EOF

# Check off a task — use sed or StrReplace
# Replace "- [ ] Task name" with "- [x] Task name"
```

The agent writes and updates the plan file directly — do not paste plan content into chat.

### Plan Content for `--init`

Agent appends this block when user runs `--init`:

```markdown
---

# skill-scaffold --init
> Started: {date}

## Phase: .cursorignore
- [ ] Run init-cursorignore.sh (create empty file)
- [ ] Read .gitignore
- [ ] Analyze project for sensitive/large/noise files not in .gitignore
- [ ] Populate .cursorignore via CLI (or skip if .gitignore covers everything)

## Phase: Deploy Prebuilt Skills
- [ ] Run deploy-prebuilt.sh
- [ ] Verify all skills copied to .cursor/skills/

## Init Summary
- [ ] Show init summary to user + suggest next step: `/skill-scaffold --agents`
```

### Plan Content for `--skills`

**Append 1 — Before detection:**

```markdown
---

# skill-scaffold --skills
> Started: {date}

## Phase: Detect
- [ ] Smart context loading (AGENTS.md or lightweight analysis)
- [ ] Convention file search
- [ ] Display context summary
- [ ] User confirmation

## Phase: Select
- [ ] Present skill catalog with recommendations
- [ ] User selects skills to generate
```

**Append 2 — After selection (example: frontend + backend + all workflow):**

```markdown

## Phase: Generate
- [ ] Generate frontend/SKILL.md
- [ ] Generate backend/SKILL.md
- [ ] Generate apply/SKILL.md
- [ ] Generate reviewer/SKILL.md
- [ ] Generate pr-description/SKILL.md

## Phase: Validate
- [ ] Completeness check (all skills)
- [ ] Cross-skill consistency
- [ ] AGENTS.md consistency

## Phase: Summarize
- [ ] Show generation summary
```

### Resulting File (example after both --init and --skills)

```markdown
---

# skill-scaffold --init
> Started: 2026-02-08

## Phase: .cursorignore
- [x] Run init-cursorignore.sh (create empty file)
- [x] Read .gitignore
- [x] Analyze project for sensitive/large/noise files not in .gitignore
- [x] Populate .cursorignore via CLI (or skip if .gitignore covers everything)

## Phase: Deploy Prebuilt Skills
- [x] Run deploy-prebuilt.sh
- [x] Verify all skills copied to .cursor/skills/

## Init Summary
- [x] Show init summary to user

---

# skill-scaffold --skills
> Started: 2026-02-08

## Phase: Detect
- [x] Smart context loading (AGENTS.md or lightweight analysis)
- [x] Convention file search
- [x] Display context summary
- [x] User confirmation

## Phase: Select
- [x] Present skill catalog with recommendations
- [x] User selects skills to generate

## Phase: Generate
- [x] Generate frontend/SKILL.md
- [ ] Generate backend/SKILL.md    ← agent resumes here
- [ ] Generate apply/SKILL.md
...
```

### Context Recovery

When a new session starts, check for an existing plan file at `$HOME/.cursor/plans/skill_scaffold_{command}_{hash}.plan.md` (where `{command}` is `init` or `skills`):

1. Derive the plan file path (see "Deriving the Path" above)
2. If the file exists, read it
3. Find the first unchecked `[ ]` task
4. Read the phase heading to understand current phase
5. Resume execution from that task
6. Do NOT re-execute already checked `[x]` tasks

---

## Workflow Overview

```
--init flow:
  0. PLAN        → Create plan file in $HOME/.cursor/plans/ (or resume if exists)
  1. CURSORIGNORE → Generate .cursorignore (via scripts/init-cursorignore.sh)
  2. DEPLOY       → Copy references/skills/* to .cursor/skills/* (via scripts/deploy-prebuilt.sh)
  3. SUMMARY      → Show what was initialized

--agents flow:
  Delegates to agents-md-generator skill (see .cursor/skills/agents-md-generator/SKILL.md)

--skills flow:
  0. PLAN      → Create plan file in $HOME/.cursor/plans/ (or resume if exists)
  1. DETECT    → Understand the project (stack, modules, conventions)
  2. SELECT    → User chooses which template skills to generate → append to plan file
  3. GENERATE  → Read template → fill → write (one at a time)
  4. VALIDATE  → Check completeness and consistency
  5. SUMMARIZE → Show everything created
```

---

## Phase 1: Codebase Detection

### 1.1 — Smart Context Loading

**Do NOT read every AGENTS.md file.** Use this decision tree:

1. Check if `PROJECT_ROOT/AGENTS.md` exists
2. If exists → read it to extract stack, modules, global rules
3. If NOT exists → perform lightweight analysis (1.2)
4. Do NOT read module-level AGENTS.md files yet — they will be read on-demand when generating domain skills

### 1.2 — Lightweight Analysis (when no AGENTS.md)

**Step 1: Detect tech stack**

| File | Indicates |
|------|-----------|
| `package.json` | Node.js / Frontend (check deps for React, Vue, Next.js, Nuxt, Angular, Svelte, Quasar...) |
| `Gemfile` | Ruby / Rails |
| `requirements.txt` / `pyproject.toml` | Python (Django, FastAPI, Flask...) |
| `go.mod` | Go |
| `Cargo.toml` | Rust |
| `composer.json` | PHP / Laravel |
| `*.csproj` / `*.sln` | .NET / C# |

**Step 2: Detect project type**

| Signals | Type |
|---------|------|
| Has frontend framework + no backend | Frontend |
| Has backend framework + no frontend views | Backend |
| Has both or is a monorepo | Fullstack |

**Step 3: Map source structure**

List main source directory to depth 2. Note directories for each domain.

**Step 4: Check for DevOps**

Look for: `.github/workflows/`, `.gitlab-ci.yml`, `Dockerfile`, `docker-compose.yml`, `terraform/`, `k8s/`

### 1.3 — Convention File Search

Search for and read these **only if they exist** (don't waste tokens on missing files):

```
**/convention*.md, **/CONTRIBUTING.md, **/STYLE_GUIDE*.md
**/.cursorrules, **/.cursor/rules/**
```

### 1.4 — Context Summary & Confirmation

Display to user:

```
Detected Project Context:

  Project Type:     {frontend / backend / fullstack}
  Tech Stack:       {framework, language, key libraries}
  Source Root:       {path}
  Domains Found:    {frontend, backend, devops — which ones}
  Context Source:    {AGENTS.md / independent analysis}
  PR Template:      {path or "not found"}
  DevOps:           {detected / not detected}

Does this look correct? Any corrections?
```

**STOP. Wait for confirmation.**

---

## Phase: Init (`--init`)

Triggered by `/skill-scaffold --init`. Runs two scripts sequentially.

### Step 1 — Create empty `.cursorignore`

```bash
bash .cursor/skills/skill-scaffold/scripts/init-cursorignore.sh
```

The script creates an empty `.cursorignore` with only a header comment. The Agent populates it in Step 2.

### Step 2 — Populate `.cursorignore`

Agent analyzes the project and writes rules via CLI. **Important:** Agent MUST use CLI commands (`cat >>`) for `.cursorignore` — Cursor system prompt restricts direct file editing of this file.

**Analysis process:**

1. **Read `.gitignore`** — understand what is already ignored. These rules MUST NOT be duplicated in `.cursorignore`.
2. **Scan the project** — identify files/directories NOT covered by `.gitignore` that fall into these categories:
   - **Sensitive content** — environment variables, credentials, keys, secrets that should not be read by the agent
   - **Token-wasting files** — large generated files (swagger specs, API docs, minified bundles, source maps, lock files) that bloat context and reduce output quality
   - **Noise files** — IDE configs, OS files, build artifacts, cache directories that add no useful context
3. **Write rules** — append only the rules that are NOT already in `.gitignore`

```bash
cat >> "$PROJECT_ROOT/.cursorignore" << 'EOF'

# Sensitive (not in .gitignore)
.env.staging
**/credentials/*.json

# Large generated files (not in .gitignore)
**/swagger.json
**/openapi.yaml
pnpm-lock.yaml

# Noise (not in .gitignore)
.vscode/
**/*.map
EOF
```

**Rules:**
- Only add what `.gitignore` does NOT already cover
- Group rules with brief category comments
- When in doubt whether a file wastes tokens, check its size — files over 500 lines are strong candidates
- If `.gitignore` is comprehensive and covers everything, append nothing — the file stays with just the header comment

### Step 3 — Deploy Prebuilt Skills

```bash
bash .cursor/skills/skill-scaffold/scripts/deploy-prebuilt.sh
```

The script copies everything under `references/skills/` into `{project_root}/.cursor/skills/`:

```
references/skills/brainstorming/             → .cursor/skills/brainstorming/
references/skills/multi-agent-brainstorming/ → .cursor/skills/multi-agent-brainstorming/
references/skills/agents-md-generator/       → .cursor/skills/agents-md-generator/
```

**Behavior:**
- If target already exists → prompts: overwrite / skip / diff
- `--dry-run` previews without copying
- New prebuilt skills added to `references/skills/` are automatically picked up

---

## Phase 3: Skill Selection

### 3.1 Skill Catalog

#### Domain Skills (generated from codebase analysis)

| ID | Template | Description | When to generate |
|----|----------|-------------|-----------------|
| `frontend` | `templates/frontend/` | Frontend architecture, component patterns, styling conventions | Project has frontend |
| `backend` | `templates/backend/` | API patterns, data layer, business logic, security | Project has backend |
| `test` | `templates/test/` | Test frameworks, file organization, factories, mocking, conventions | Project has tests |
| `devops` | `templates/devops/` | CI/CD, deployment, infrastructure, monitoring | Project has DevOps files |

#### Workflow Skills (generated, reference domain skills)

| ID | Template | Description | Dependencies |
|----|----------|-------------|-------------|
| `apply` | `templates/apply/` | Coordinate implementation by routing to domain skills | Domain skills, `@test` |
| `reviewer` | `templates/reviewer/` | Multi-perspective review with domain skill references | Domain skills, `@multi-agent-brainstorming` |
| `pr-description` | `templates/pr-description/` | Generate PR description from git changes | None |

#### Prebuilt Skills (copied via `scripts/deploy-prebuilt.sh`)

| ID | Source | Description |
|----|--------|-------------|
| `brainstorming` | `references/skills/brainstorming/` | Structured ideation before implementation |
| `multi-agent-brainstorming` | `references/skills/multi-agent-brainstorming/` | Multi-agent design review for high-risk changes |
| `agents-md-generator` | `references/skills/agents-md-generator/` | Generate and maintain AGENTS.md convention files |

### 3.2 Catalog Presentation

**If user specifies skills:** Map to catalog, confirm, proceed.

**If user does not specify:** Show the catalog grouped by category. Recommend based on project type:

| Project Type | Recommended Domain | Recommended Workflow |
|--------------|-------------------|---------------------|
| Frontend | `frontend`, `test` | `apply`, `reviewer`, `pr-description` |
| Backend | `backend`, `test` | `apply`, `reviewer`, `pr-description` |
| Fullstack | `frontend`, `backend`, `test` | `apply`, `reviewer`, `pr-description` |
| + DevOps detected | Add `devops` | — |

**If user says "all":** Generate all applicable skills in order: domain skills first → workflow skills.

### 3.3 Generation Order

Domain skills MUST be generated before workflow skills (because workflow skills reference them):

```
1. frontend  (if applicable)
2. backend   (if applicable)
3. test      (if project has tests)
4. devops    (if applicable)
5. apply     (references domain skills + @test)
6. reviewer  (references domain skills + @multi-agent-brainstorming)
7. pr-description
```

---

## Phase 4: Generate Skills

### 4.1 Sequential Generation

For each selected skill, in order:

1. **Read** the template: `templates/{skill-id}/SKILL.template.md`
2. **Read** the resolution rules: `templates/{skill-id}/RESOLUTION.md`
3. **For domain skills:** Read relevant module AGENTS.md and sample 3-5 files to understand patterns (this is when module-level AGENTS.md gets read — on demand, not upfront)
4. **Fill** each placeholder using detected context and resolution rules
5. **Write** the file directly → check `[x]` in plan file → release context → next skill

### 4.2 File Output

Write to: `{project_root}/.cursor/skills/{skill-name}/SKILL.md`

Do NOT overwrite existing files without asking. After all skills are written, user reviews and adjusts if needed.

---

## Phase 5: Validation

### 5.1 Completeness Check

- [ ] YAML frontmatter complete (name, description, version, created, platforms, category, tags, risk)
- [ ] Contains `## Purpose` and `## When to Use`
- [ ] Contains workflow steps or convention sections
- [ ] Contains `## Principles`
- [ ] No remaining `{{PLACEHOLDER}}` markers
- [ ] Under 300 lines (recommended max)

### 5.2 Cross-Skill Consistency

- Domain skill references in `apply` and `reviewer` match actually generated domain skills
- Module directories are consistent across all skills
- `apply` next-steps reference `@reviewer` and `@pr-description`
- `reviewer` references `@multi-agent-brainstorming` for escalation
- `pr-description` skill section lists all generated skills

### 5.3 AGENTS.md Consistency

If AGENTS.md files exist:
- Conventions in domain skills match AGENTS.md rules
- Flag discrepancies before writing

### 5.4 Generation Summary

```
Skill Scaffolding Complete

  Prebuilt (copied via deploy-prebuilt.sh):
    ✓ .cursor/skills/brainstorming/SKILL.md
    ✓ .cursor/skills/multi-agent-brainstorming/SKILL.md
    ✓ .cursor/skills/agents-md-generator/SKILL.md

  Domain (generated):
    ✓ .cursor/skills/frontend/SKILL.md ({N} lines)
    ✓ .cursor/skills/backend/SKILL.md ({N} lines)
    ✓ .cursor/skills/test/SKILL.md ({N} lines)
    ✓ .cursor/skills/devops/SKILL.md ({N} lines)

  Workflow (generated):
    ✓ .cursor/skills/apply/SKILL.md ({N} lines)
    ✓ .cursor/skills/reviewer/SKILL.md ({N} lines)
    ✓ .cursor/skills/pr-description/SKILL.md ({N} lines)

  Skipped: {list or "none"}

  How skills connect:
    @apply        → routes to @frontend, @backend, @test, @devops
    @reviewer     → references domain skills + @multi-agent-brainstorming
    @brainstorming → escalates to @multi-agent-brainstorming for high-risk

  Usage:
    - Implement feature → /apply
    - Review code       → /reviewer
    - Create PR         → /pr-description
    - Design/plan       → /brainstorming
```

---

## Key Principles

- **Single Responsibility** — Each skill has one job. Coordinators delegate, domain skills know patterns.
- **Smart Context** — Read AGENTS.md only when you lack information. Never bulk-load.
- **Domain-Informed** — Workflow skills reference domain skills for architecture accuracy.
- **Evidence-Based** — All rules derived from actual code or AGENTS.md, never fabricated.
- **Write-First** — Generate and write all skills directly. User reviews after completion.
- **Sequential** — One skill at a time to manage context window.
- **Extensible** — Add templates under `templates/` or prebuilts under `references/skills/`.
- **Non-Destructive** — Never overwrite without asking.
- **YAGNI / SOLID / DRY** — Enforced in all generated skills.
