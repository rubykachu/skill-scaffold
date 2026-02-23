---
name: frontend
description: "{{DESCRIPTION}}"
version: 1.0.0
created: {{DATE}}
platforms: [cursor, claude-code]
category: domain
tags: [frontend, ui, components, {{FRAMEWORK_TAG}}]
risk: safe
---

# frontend

## Purpose

Domain expertise for frontend development in this project. Defines architecture patterns, component conventions, state management approach, and coding standards. Referenced by `@apply` (for implementation) and `@reviewer` (for review).

## When to Use

- Referenced by `@apply` when implementing frontend features
- Referenced by `@reviewer` when reviewing frontend code
- Directly invoked when user asks frontend-specific questions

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

### Component Patterns

{{COMPONENT_PATTERNS}}

### State Management

{{STATE_MANAGEMENT}}

### Styling

{{STYLING_CONVENTIONS}}

### Routing

{{ROUTING_PATTERNS}}

### API Integration

{{API_INTEGRATION}}

### Testing

This project uses **{{TEST_FRAMEWORK}}** for frontend testing. For detailed conventions (component testing, mocking, selectors, assertions), reference `@test`.

**Before implementing, confirm the testing approach with the user:**

| Approach | Flow | When to use |
|----------|------|-------------|
| **TDD** | Write failing test → implement → green → refactor | User prefers test-first, complex interactions, state logic |
| **Implement-first** | Implement → visual verify → write tests after | User prefers to build UI first, then stabilize with tests |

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
- **SOLID** — Single responsibility per component/module
- **DRY** — Extract shared patterns, but not prematurely
- **Follow existing patterns** — Consistency beats personal preference
- **Convention over configuration** — When the project has a way, follow it
