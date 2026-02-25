---
name: pr-description
description: "Generate PR title, description, and commit message by analyzing git changes. Fills the project's PR template and follows conventional commit format. Supports submodule PRs."
version: 1.0.0
created: 2026-02-25
platforms: [cursor, claude-code]
category: git
tags: [pr, pull-request, git, description]
risk: safe
---

# pr-description

## Purpose

Analyze git changes on the current branch and generate a complete PR package: title, description, and commit message. Fills the project's PR template and adapts to whatever template structure exists.

## When to Use

- User says "create PR", "PR description", "write PR", "prepare PR"
- User asks for commit message, PR title
- After changes are ready to push

---

## Process

### 1. Gather Changes

```bash
git branch --show-current
git log --oneline -20
git diff --name-only --cached
git diff --name-only
```

Read the actual diff content to understand what changed.

### 2. Detect Submodules

Check if the project uses git submodules:

```bash
# Check for .gitmodules
cat .gitmodules 2>/dev/null

# Check if any submodule has staged changes
git diff --cached --name-only | grep -f <(git config --file .gitmodules --get-regexp path | awk '{print $2}')
```

**If submodules with changes are detected:**
- Note which submodules have changes (staged commits)
- Each submodule with changes needs its own PR description
- The main repo PR should reference the submodule PR(s) in the "Related PRs" section

### 3. Read Template(s)

**Main repo template** — look in this order:
1. `.github/pull_request_template.md`
2. `.github/PULL_REQUEST_TEMPLATE.md`

**Submodule template(s)** — for each submodule with changes:
1. Check `{submodule_path}/.github/pull_request_template.md`
2. If not found, use the same fallback as the main repo

### 4. Analyze & Think

- **What type of change?** Feature, bugfix, refactor, chore
- **Which modules/areas are affected?** Map changed files to project structure
- **What's the user-facing impact?**
- **What could break?** Shared code, cross-feature dependencies
- **Which environment/context to test?**
- **Submodule impact** — if submodule changed, how does it affect the main repo? What depends on the updated submodule?

### 5. Fill Template(s)

- Understand the intent of each section from its heading and comments
- Be concrete — use actual file names, routes, feature names from the diff
- Be concise — match the level of detail the template asks for
- Checkboxes — check what actually applies, don't blindly check all
- Placeholders — if information is unknown (e.g., ticket ID), leave placeholder and tell user

#### 5.1 — When the PR adds or changes Cursor skills

If the diff includes files under `.cursor/skills/`, add a **Cursor Skills** section to the PR description. For each skill added or changed:

1. **Summary** — one sentence: purpose + when to use
2. **Usage** — example prompt using `@skill-name`

| Skill | Summary | Example |
|-------|---------|---------|
| `skill-scaffold` | Generate project-level Cursor skills; use when setting up a new project or onboarding AI agents | `/skill-scaffold --skills` |
| `brainstorming` | Structured ideation before implementation; use before creative or constructive work | `@brainstorming` |
| `multi-agent-brainstorming` | Multi-agent design review for higher confidence; use when design needs risk reduction | `@multi-agent-brainstorming` |
| `agents-md-generator` | Generate AGENTS.md convention files; use when creating or updating agent guides | `/skill-scaffold --agents` |
| `reviewer` | Multi-perspective code review with escalation; use for PR or change review | `@reviewer` |
| `release` | Create GitHub release with semantic versioning; use when ready to publish | `@release` |
| `pr-description` | Generate PR description from git changes; use when creating a PR | `@pr-description` |

If the diff includes skills not listed above, list them in the table with their purpose and an example prompt.

#### 5.2 — Submodule PRs

For each submodule with changes, generate a separate PR description:

1. `cd {submodule_path}` and gather changes (`git log`, `git diff`)
2. Read the submodule's own PR template
3. Fill the template following the same rules above
4. In the submodule PR: mention which parent repo(s) consume this change
5. In the main repo PR: add a "Related PRs" entry linking to the submodule PR

**Output order:**
1. Submodule PR description(s) — create these first since the main PR references them
2. Main repo PR description — includes "Related PRs" links

### 6. Generate PR Title

Format: `<type>(<scope>): <short summary>`

**Type** — from the change analysis in step 4:

| Type | When |
|------|------|
| `feat` | New feature or capability |
| `fix` | Bug fix |
| `refactor` | Code restructure, no behavior change |
| `chore` | Build, CI, dependencies, tooling |
| `docs` | Documentation only |
| `test` | Adding or updating tests |
| `style` | Formatting, whitespace, no logic change |
| `perf` | Performance improvement |

**Scope** — the primary module or area affected (e.g., `frontend`, `auth`, `api`, `ci`). Omit if change is cross-cutting.

**Summary** — imperative mood, lowercase, no period, max 72 chars.

Examples:
```
feat(auth): add SSO login with Google OAuth
fix(api): handle null response from payment gateway
refactor(components): extract shared form validation logic
chore(ci): add parallel test execution to GitHub Actions
```

### 7. Generate Commit Message

If the branch has multiple small commits that should be squashed, or the user asks for a commit message, generate one following this format:

```
<type>(<scope>): <summary>

<body>

<footer>
```

**Rules:**
- **Summary line** — same format as PR title (type, scope, imperative, max 72 chars)
- **Body** — wrap at 72 chars. Explain *what* and *why*, not *how*. Use bullet points for multiple changes. Separate from summary with a blank line.
- **Footer** — optional. Use for breaking changes (`BREAKING CHANGE: ...`) or issue references (`Closes #123`).

Example:
```
feat(auth): add SSO login with Google OAuth

- Integrate Google OAuth2 using passport-google-oauth20
- Add callback route and session handling
- Store OAuth tokens encrypted in user profile
- Add login button to auth page

Closes #456
```

**Single-commit branches:** If the branch has exactly one commit and no staged changes, skip this step — the existing commit message is sufficient.

### 8. Output

Present the complete PR package:

```
## PR Title
<generated title>

## Commit Message
<generated commit message>

## PR Description: {repo-or-submodule-name}
(markdown code block with filled template)
```

If submodules have changes, output submodule PR descriptions first, then the main repo.

If only the main repo has changes (no submodule changes), output a single PR description.

---

## Principles

- **Template is the source of truth** — follow its structure, don't add or skip sections
- **Concise** — reviewer should understand the PR in 30 seconds
- **Honest** — small change = small description. Don't inflate
- **Smart context** — Only read AGENTS.md or domain skills when you need more info about the change
- **English by default** — unless user requests another language
- **Conventional Commits** — PR title and commit message follow conventional commit format
