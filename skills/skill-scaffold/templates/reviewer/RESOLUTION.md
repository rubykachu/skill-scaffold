# Reviewer — Placeholder Resolution Rules

How to fill each `{{PLACEHOLDER}}` in the reviewer template using detected codebase context.

## Simple Substitutions

| Placeholder | Resolution |
|-------------|------------|
| `{{DESCRIPTION}}` | "Multi-perspective code review with domain skill references (@frontend, @backend, @test, @devops) and risk-based escalation to @multi-agent-brainstorming." |
| `{{DATE}}` | Current date in YYYY-MM-DD format |

## File Pattern Mapping

### `{{FRONTEND_FILE_PATTERNS}}`

List detected frontend file patterns. Example:
```
`src/components/**`, `src/pages/**`, `src/stores/**`, `*.vue`, `*.tsx`, `*.css`
```
Use actual directories from detection. If no frontend detected, remove the Frontend row.

### `{{BACKEND_FILE_PATTERNS}}`

List detected backend file patterns. Example:
```
`app/controllers/**`, `app/models/**`, `app/services/**`, `*.rb`, `spec/**`
```
Use actual directories. If no backend detected, remove the Backend row.

### `{{TEST_FILE_PATTERNS}}`

List detected test file patterns. Example:
```
`spec/**`, `test/**`, `__tests__/**`, `*_spec.rb`, `*.test.ts`, `*.spec.ts`
```
Use actual directories from detection. If no test directory detected, remove the Test row.

### `{{DEVOPS_FILE_PATTERNS}}`

List detected DevOps file patterns. Example:
```
`.github/workflows/**`, `Dockerfile`, `docker-compose.yml`, `terraform/**`, `k8s/**`
```
These are usually consistent. If no DevOps files detected, remove the DevOps row.

## Domain Review Focus

### `{{FRONTEND_REVIEW_FOCUS}}`

Generate 5-7 bullet points of **framework-specific** frontend review checks.

| Stack | Example Checks |
|-------|---------------|
| Vue 3 | Reactivity pitfalls, `<script setup>` consistency, Pinia store patterns, `v-html` XSS, missing computed |
| React | Hook rules, stale closures, key props, memo misuse, `dangerouslySetInnerHTML` |
| Angular | Change detection strategy, OnPush correctness, RxJS subscription leaks |

Base on **actual patterns found in codebase**, not generic advice.

If no frontend domain: remove this subsection entirely.

### `{{BACKEND_REVIEW_FOCUS}}`

Generate 5-7 bullet points.

| Stack | Example Checks |
|-------|---------------|
| Rails | ActiveRecord misuse, N+1 queries, mass assignment, callback order, migration safety |
| Django | ORM misuse, missing migrations, queryset evaluation, `extra()`/`raw()` injection |
| FastAPI | Async/await correctness, Pydantic validation, dependency injection patterns |
| Express/NestJS | Middleware ordering, error propagation, async handler wrapping |

If no backend domain: remove this subsection entirely.

### `{{TEST_REVIEW_FOCUS}}`

Generate 5-7 bullet points for reviewing test changes:
- Test follows project conventions (naming, file placement, factory usage)
- Tests cover the behavior being changed, not just happy path
- No implementation-detail testing (testing internal state instead of behavior)
- Proper setup/teardown (no leaked state between tests)
- Factory/fixture usage matches project patterns
- Mocking is used only where necessary (external services, time, randomness)
- Test descriptions are readable as specifications

If no `@test` skill generated: review test patterns inline based on observed conventions.

### `{{DEVOPS_REVIEW_FOCUS}}`

Generate 4-6 bullet points:
- CI pipeline correctness (job dependencies, artifact handling)
- Docker best practices (multi-stage builds, layer caching, non-root user)
- Secrets exposure (env vars logged, committed credentials)
- Deployment safety (rollback capability, health checks)
- Infrastructure drift (IaC matches actual state)

If no DevOps files detected: remove this subsection entirely.

## Domain Adaptation

The reviewer template adapts to the project by:

1. **Removing unused domains** — If the project is frontend-only, remove all backend and devops sections (file patterns, review focus, integration reviewer)
2. **Adjusting risk criteria** — Frontend-only projects rarely need multi-agent-brainstorming escalation for simple component changes
3. **Domain skill references** — Only reference skills that were actually generated (`@frontend`, `@backend`, `@test`, `@devops`)
