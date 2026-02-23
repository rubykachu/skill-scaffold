---
name: reviewer
description: "{{DESCRIPTION}}"
version: 1.0.0
created: {{DATE}}
platforms: [cursor, claude-code]
category: code-review
tags: [review, multi-agent, security, performance, conventions]
risk: safe
---

# reviewer

## Purpose

Review code changes using a multi-agent perspective. Each review role brings domain expertise by referencing the project's domain skills (`@frontend`, `@backend`, `@test`, `@devops`). This prevents blind spots where a generalist review misses architecture-specific issues.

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

Group changed files by domain:

| Domain | File patterns |
|--------|--------------|
| Frontend | {{FRONTEND_FILE_PATTERNS}} |
| Backend | {{BACKEND_FILE_PATTERNS}} |
| Test | {{TEST_FILE_PATTERNS}} |
| DevOps | {{DEVOPS_FILE_PATTERNS}} |

---

## Step 2: Context Loading (Smart)

**DO NOT bulk-read all AGENTS.md files.** Load context on demand.

1. If you recognize the files and patterns → proceed directly
2. If you're unsure about conventions for a domain → read that domain's `AGENTS.md` only
3. If changed files span multiple domains → read root `AGENTS.md` for the module map
4. Reference the domain skill (`@frontend`, `@backend`, `@test`, `@devops`) to understand architecture patterns

---

## Step 3: Multi-Perspective Review

Review changes through **sequential role-based perspectives**. Each role must reference the relevant domain skill for architecture accuracy.

### 3.1 — Domain Expert (per affected domain)

For **frontend** changes → reference `@frontend`:
{{FRONTEND_REVIEW_FOCUS}}

For **backend** changes → reference `@backend`:
{{BACKEND_REVIEW_FOCUS}}

For **test** changes → reference `@test`:
{{TEST_REVIEW_FOCUS}}

For **devops** changes → reference `@devops`:
{{DEVOPS_REVIEW_FOCUS}}

### 3.2 — Skeptic / Risk Assessor

Assume this code will fail in production. Check:

- What happens if the API returns error/empty/timeout?
- What happens with concurrent access?
- What if input is at boundary values (0, max, negative, null)?
- What if the user navigates away mid-operation?
- Are there race conditions or state inconsistencies?
- Does this change break existing functionality?

### 3.3 — Constraint Guardian

Check non-functional requirements:

- **Performance**: Missing optimization, unnecessary re-renders, N+1 queries, unbounded data
- **Security**: Hardcoded secrets, unsanitized input, missing auth checks, exposed sensitive data
- **Maintainability**: Code complexity, unclear naming, missing types, dead code
- **Convention compliance**: File placement, naming, imports, patterns per AGENTS.md

### 3.4 — Integration Reviewer

For changes spanning multiple domains:

- Are contracts between frontend and backend consistent? (API shape, types, error format)
- Do CI/CD changes align with application changes?
- Are shared types/interfaces updated everywhere they're used?

---

## Step 4: Risk Assessment

Classify the change:

| Risk Level | Criteria | Action |
|------------|----------|--------|
| **Low** | 1 domain, < 5 files, no shared code | Standard review (Steps 1-3) |
| **Medium** | 2 domains or touches shared code | Full review (Steps 1-3) with domain skill references |
| **High** | 3+ domains, auth changes, data model changes, breaking API | Full review + hand off to `@multi-agent-brainstorming` |

If **High risk**: invoke `@multi-agent-brainstorming` with the review findings as input. The structured multi-agent process will surface deeper issues.

---

## Step 5: Report

Group findings by severity. Be direct — state the problem, state the fix.

```markdown
## Code Review Report

**Files reviewed:** {N}
**Domains:** {frontend / backend / devops}
**Risk level:** {Low / Medium / High}

---

### 🔴 BLOCKING ({N})

Issues that must be fixed — bugs, security risks, or hard convention violations.

**1. [{Domain}] [{Category}] {Title}** — `{file}:{line}`
> {Description}
> **Fix:** {concrete fix}

---

### 🟡 IMPORTANT ({N})

Issues that should be fixed — performance, edge cases, best practice violations.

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
| 🔴 BLOCKING | Bug, security flaw, or MUST rule violation | Fix before merge |
| 🟡 IMPORTANT | Performance, edge case, SHOULD rule violation | Fix recommended |
| 🟢 MINOR | Style, naming, suggestion | Fix when convenient |

---

## Principles

- **Domain-informed** — Reference domain skills to avoid misjudging architecture patterns
- **Smart context** — Load AGENTS.md only when you lack information, not by default
- **Practical** — Every finding has a concrete fix, not just a complaint
- **Proportional** — Don't flag 20 minor issues when there are 2 blocking ones
- **Escalate when unsure** — High-risk changes go to `@multi-agent-brainstorming`
- **Honest** — If the code is clean, say so. Don't invent issues
