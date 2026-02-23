---
name: test
description: "{{DESCRIPTION}}"
version: 1.0.0
created: {{DATE}}
platforms: [cursor, claude-code]
category: domain
tags: [testing, {{TEST_FRAMEWORK_TAGS}}]
risk: safe
---

# test

## Purpose

Domain expertise for testing in this project. Defines test frameworks, file organization, patterns (factories, mocking, fixtures), and conventions for each test type. Referenced by `@apply` (for implementation) and `@reviewer` (for review).

## When to Use

- Referenced by `@apply` when writing tests as part of feature work
- Directly invoked when user asks to write, fix, or refactor tests
- User says "write tests", "add specs", "rspec", "unit test", "e2e test", "test this"

---

## Stack

{{TEST_STACK}}

## Test Types

{{TEST_TYPES}}

---

## Directory Structure

{{TEST_DIRECTORY_STRUCTURE}}

---

## Conventions

### File Naming

{{FILE_NAMING}}

### Test Organization

{{TEST_ORGANIZATION}}

### Factories / Fixtures

{{FACTORIES_FIXTURES}}

### Mocking & Stubbing

{{MOCKING_PATTERNS}}

### Assertions & Matchers

{{ASSERTION_PATTERNS}}

---

## Patterns

### ✅ Good

```{{LANG}}
{{GOOD_TEST_EXAMPLE}}
```

### ❌ Bad

```{{LANG}}
{{BAD_TEST_EXAMPLE}}
```

---

## Coding Standards

### DO:

{{DO_RULES}}

### DO NOT:

{{DONT_RULES}}

---

## Running Tests

{{RUN_COMMANDS}}

---

## Related Files

{{RELATED_FILES}}

---

## Principles

- **Test behavior, not implementation** — Tests should verify what the code does, not how it does it
- **Follow existing patterns** — Match the style of sibling test files before inventing new patterns
- **One assertion concept per test** — Each test case validates one behavior
- **Readable test names** — Test descriptions should read as specifications
- **Use project factories/fixtures** — Never invent test data patterns that differ from existing ones
- **Fast by default** — Prefer unit tests; use integration/e2e only when unit tests cannot cover the scenario
