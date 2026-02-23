# Apply — Placeholder Resolution Rules

How to fill each `{{PLACEHOLDER}}` in the apply template using detected codebase context.

## Simple Substitutions

| Placeholder | Resolution |
|-------------|------------|
| `{{DESCRIPTION}}` | "Coordinate feature implementation by routing to domain skills (@frontend, @backend, @devops) with YAGNI/SOLID/DRY enforcement." |
| `{{DATE}}` | Current date in YYYY-MM-DD format |

## Template Adaptation Notes

The `apply` skill is mostly **static** — it acts as a coordinator and its structure doesn't change much between projects. The key project-specific adaptations are:

1. **Phase 4 Domain Routing table** — Only include rows for domains that exist in the project. If the project is frontend-only, remove the backend and devops rows. If fullstack, keep all. Always include `@test` if the `test` skill was generated.

2. **Phase 5 Self-check** — Add any project-specific checks from AGENTS.md (e.g., i18n requirements, specific testing expectations).

3. **Domain skill references** — The `@frontend`, `@backend`, `@devops`, `@test` references must match the actual generated skill names. These skills must be generated before or alongside `apply`.

## Generation Dependencies

The `apply` skill references domain skills. Ensure they are generated first or in the same session:

| Project Type | Required Domain Skills |
|--------------|----------------------|
| Frontend-only | `@frontend`, `@test` |
| Backend-only | `@backend`, `@test` |
| Fullstack | `@frontend`, `@backend`, `@test` |
| Any with CI/CD | Add `@devops` |

If a domain skill was not generated (user skipped it), remove references to it from the apply skill.
