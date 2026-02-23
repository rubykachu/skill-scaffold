---
name: backend
description: "{{DESCRIPTION}}"
version: 1.0.0
created: {{DATE}}
platforms: [cursor, claude-code]
category: domain
tags: [backend, api, database, {{FRAMEWORK_TAG}}]
risk: safe
---

# backend

## Purpose

Domain expertise for backend development in this project. Defines API patterns, data layer conventions, business logic organization, and security standards. Referenced by `@apply` (for implementation) and `@reviewer` (for review).

## When to Use

- Referenced by `@apply` when implementing backend features
- Referenced by `@reviewer` when reviewing backend code
- Directly invoked when user asks backend-specific questions

---

## Stack

{{STACK_SUMMARY}}

## Architecture

{{ARCHITECTURE_OVERVIEW}}

---

## Module Structure

{{MODULE_STRUCTURE}}

---

## Conventions

### API Patterns

{{API_PATTERNS}}

### Data Layer

{{DATA_LAYER}}

### Business Logic

{{BUSINESS_LOGIC}}

### Authentication & Authorization

{{AUTH_PATTERNS}}

### Error Handling

{{ERROR_HANDLING}}

### Testing

This project uses **{{TEST_FRAMEWORK}}** for backend testing. For detailed conventions (factories, mocking, file placement, naming, assertions), reference `@test`.

**Before implementing, confirm the testing approach with the user:**

| Approach | Flow | When to use |
|----------|------|-------------|
| **TDD** | Write failing test → implement → green → refactor | User prefers test-first, safety-critical logic, complex business rules |
| **Implement-first** | Implement → manual verify → write tests after | User prefers to explore/prototype first, then stabilize with tests |

Ask: _"Should I write tests first (TDD) or implement first and add tests after?"_

If user does not specify, **do not assume** — ask once. Follow whichever approach they choose for the remainder of the task.

---

## Coding Standards

### DO:

{{DO_RULES}}

### DO NOT:

{{DONT_RULES}}

---

## Related Files

{{RELATED_FILES}}

---

## Principles

- **YAGNI** — Don't build what isn't asked for
- **SOLID** — Single responsibility per class/module, dependency inversion for testability
- **DRY** — Extract shared logic into services/operations, but not prematurely
- **Follow existing patterns** — Consistency beats personal preference
- **Security by default** — Validate input, authorize access, never trust client data
