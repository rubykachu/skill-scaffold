---
name: reviewer
description: "Multi-perspective code review with risk-based escalation to @multi-agent-brainstorming."
version: 1.0.0
created: 2026-02-25
platforms: [cursor, claude-code]
category: code-review
tags: [review, multi-agent, security, performance, conventions]
risk: safe
---

# reviewer

## Purpose

Review code changes using a multi-agent perspective. Each review role checks changes against the project's conventions (AGENTS.md) and file-type-specific rules. This prevents blind spots where a generalist review misses structural or consistency issues.

For high-impact or high-risk changes, hand off to `@multi-agent-brainstorming` for full structured review.

## When to Use

- After implementing a feature or fix
- Before committing or creating a PR
- User says "review", "check code", "review changes"
- When reviewing code written by another agent or developer

---

## Step 1: Identify Changed Files

Determine scope by priority:

1. **User specifies files/directories** — use exactly what they provide
2. **Staged + unstaged changes** — `git diff --name-only` and `git diff --name-only --cached`
3. **Recent commits on current branch** — `git log --oneline -10` then `git diff --name-only {commit}..HEAD`

Group changed files by category:

| Category | File patterns |
|----------|--------------|
| Orchestration | `skills/skill-scaffold/SKILL.md` |
| Templates | `skills/skill-scaffold/templates/**/*.md` |
| Prebuilt skills | `skills/skill-scaffold/references/skills/**` |
| Scripts | `scripts/**`, `skills/skill-scaffold/scripts/*.sh` |
| Documentation | `README.md`, `README.vi.md`, `CHANGELOG.md`, `AGENTS.md`, `release-notes.md` |

---

## Step 2: Context Loading (Smart)

**DO NOT bulk-read all files.** Load context on demand.

1. If you recognize the files and patterns → proceed directly
2. If you're unsure about conventions → read `AGENTS.md` at the project root
3. For template changes → read the paired `RESOLUTION.md` to check placeholder consistency

---

## Step 3: Multi-Perspective Review

Review changes through **sequential role-based perspectives**.

### 3.1 — Content Expert (per file category)

For **SKILL.md / orchestration** changes:
- YAML frontmatter complete and valid (name, description, version, platforms, category, tags, risk)
- Command routing table matches documented workflows
- Generation order is consistent with skill dependencies
- Plan file format and progress tracking logic are correct
- No hardcoded project names — uses "this project" / "the codebase"

For **template** changes (`SKILL.template.md` + `RESOLUTION.md`):
- Every `{{PLACEHOLDER}}` in the template has a matching entry in RESOLUTION.md
- Every entry in RESOLUTION.md corresponds to a placeholder in the template
- Resolution rules are clear and unambiguous (no vague "fill appropriately")
- Template follows SKILL.md structure (frontmatter, Purpose, When to Use, Principles)
- Template stays under 300 lines when all placeholders are filled

For **prebuilt skill** changes:
- File is named `SKILL.template.md` (not `SKILL.md` — avoids AI confusion in this repo)
- Skill is self-contained and project-agnostic (no project-specific references)
- `deploy-prebuilt.sh` will correctly rename to `SKILL.md` on copy

For **script** changes (`.sh`):
- Starts with `#!/usr/bin/env bash` and `set -euo pipefail`
- Compatible with bash 3.x (macOS default) — no associative arrays, no `${var,,}`
- All variable expansions are quoted (`"$VAR"`, not `$VAR`)
- Handles missing files/directories gracefully
- Interactive prompts use `read -rp` with sensible defaults

For **documentation** changes:
- README reflects current feature set and command syntax
- CHANGELOG follows existing format
- AGENTS.md architecture section matches actual file structure

### 3.2 — Skeptic / Risk Assessor

Assume this change will cause problems. Check:

- What happens if a script is run from the wrong directory?
- What happens if a referenced file doesn't exist?
- What if a placeholder is misspelled or missing from RESOLUTION.md?
- What if `deploy-prebuilt.sh` encounters permissions issues?
- Does this change break existing generated skills in target projects?
- Are there edge cases in path handling (spaces, symlinks, relative vs absolute)?

### 3.3 — Constraint Guardian

Check non-functional requirements:

- **Consistency**: File naming follows conventions (`kebab-case` dirs, `UPPERCASE.md` files, `kebab-case.sh` scripts)
- **Completeness**: New templates have both `SKILL.template.md` and `RESOLUTION.md`
- **Maintainability**: No duplicated content across templates — shared patterns should be in the orchestration SKILL.md
- **Convention compliance**: Changes align with rules documented in AGENTS.md
- **Size**: SKILL.md files stay under recommended 300-line limit

### 3.4 — Integration Reviewer

For changes spanning multiple areas:

- Do template changes require corresponding RESOLUTION.md updates?
- Do new prebuilt skills need entries in `deploy-prebuilt.sh` or the Skill Catalog?
- Does a SKILL.md workflow change require README/CHANGELOG updates?
- Are cross-references between skills consistent (e.g., `@reviewer` references `@multi-agent-brainstorming`)?

---

## Step 4: Risk Assessment

Classify the change:

| Risk Level | Criteria | Action |
|------------|----------|--------|
| **Low** | 1 file category, < 5 files, docs-only | Standard review (Steps 1-3) |
| **Medium** | 2+ categories or touches orchestration SKILL.md | Full review (Steps 1-3) |
| **High** | Changes template system, generation flow, or deploy scripts | Full review + hand off to `@multi-agent-brainstorming` |

If **High risk**: invoke `@multi-agent-brainstorming` with the review findings as input.

---

## Step 5: Report

Group findings by severity. Be direct — state the problem, state the fix.

```markdown
## Code Review Report

**Files reviewed:** {N}
**Categories:** {orchestration / templates / scripts / docs}
**Risk level:** {Low / Medium / High}

---

### 🔴 BLOCKING ({N})

Issues that must be fixed — bugs, broken templates, or hard convention violations.

**1. [{Category}] [{Type}] {Title}** — `{file}:{line}`
> {Description}
> **Fix:** {concrete fix}

---

### 🟡 IMPORTANT ({N})

Issues that should be fixed — inconsistencies, missing resolution rules, edge cases.

---

### 🟢 MINOR ({N})

Nice-to-fix — style, naming, minor improvements.

---

### ✅ CLEAN

Files that passed all checks: {list}
```

---

## Severity Definitions

| Severity | Meaning | Action |
|----------|---------|--------|
| 🔴 BLOCKING | Broken template, missing placeholder resolution, script error | Fix before merge |
| 🟡 IMPORTANT | Inconsistency, edge case, missing cross-reference | Fix recommended |
| 🟢 MINOR | Style, naming, suggestion | Fix when convenient |

---

## Principles

- **Smart context** — Load AGENTS.md only when you lack information, not by default
- **Practical** — Every finding has a concrete fix, not just a complaint
- **Proportional** — Don't flag 20 minor issues when there are 2 blocking ones
- **Escalate when unsure** — High-risk changes go to `@multi-agent-brainstorming`
- **Honest** — If the code is clean, say so. Don't invent issues
