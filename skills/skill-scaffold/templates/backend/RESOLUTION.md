# Backend — Placeholder Resolution Rules

How to fill each `{{PLACEHOLDER}}` in the backend template using detected codebase context.

## Simple Substitutions

| Placeholder | Resolution |
|-------------|------------|
| `{{DESCRIPTION}}` | "Backend domain expertise for {detected_framework} projects. API patterns, data layer, business logic, and security standards." |
| `{{DATE}}` | Current date in YYYY-MM-DD format |
| `{{FRAMEWORK_TAG}}` | Lowercase framework name (e.g., `rails`, `django`, `fastapi`, `express`, `nestjs`) |

## Contextual Sections

### `{{STACK_SUMMARY}}`

```
| Layer | Technology |
|-------|-----------|
| Framework | Rails / Django / FastAPI / Express / NestJS / ... |
| Language | Ruby / Python / TypeScript / Go / ... |
| Database | PostgreSQL / MySQL / MongoDB / ... |
| ORM | ActiveRecord / SQLAlchemy / Prisma / TypeORM / ... |
| Auth | Devise / JWT / Passport / ... |
| Queue | Sidekiq / Celery / BullMQ / ... |
| Testing | RSpec / pytest / Jest / ... |
```

### `{{ARCHITECTURE_OVERVIEW}}`

3-5 bullet points based on detected code:
- Architectural style (MVC, Clean Architecture, Hexagonal, etc.)
- Service/operation pattern presence
- Job/queue usage
- Middleware/interceptor chain
- API versioning approach

### `{{MODULE_STRUCTURE}}`

Table mapping detected directories:
```
| Directory | Purpose | Example |
|-----------|---------|---------|
| app/controllers/ | Request handling | UsersController |
| app/services/ | Business logic | PaymentService |
| app/models/ | Data models | User, Order |
| ... | ... | ... |
```

### `{{API_PATTERNS}}`

4-6 bullet points:
- REST / GraphQL / gRPC conventions
- Endpoint naming and versioning
- Request/response format (serializers, schemas)
- Pagination approach
- Rate limiting

### `{{DATA_LAYER}}`

4-6 bullet points:
- ORM usage patterns (queries, scopes, relations)
- Migration conventions
- Indexing strategy observed
- Data validation approach (model vs form vs schema)

### `{{BUSINESS_LOGIC}}`

3-5 bullet points:
- Where business logic lives (services, operations, use cases, or models)
- Transaction handling patterns
- Cross-cutting concerns (logging, auditing)

### `{{AUTH_PATTERNS}}`

3-4 bullet points:
- Authentication mechanism
- Authorization/permission model (RBAC, policy-based, etc.)
- Token/session handling
- Multi-tenancy approach (if applicable)

### `{{ERROR_HANDLING}}`

3-4 bullet points:
- Error response format
- Exception hierarchy
- Logging and monitoring integration
- User-facing vs internal errors

### `{{TEST_FRAMEWORK}}`

The primary test framework detected from dependencies:
- Ruby → `RSpec` or `Minitest`
- Python → `pytest` or `unittest`
- Node.js → `Jest` or `Vitest`
- Go → `Go test`
- .NET → `xUnit` or `NUnit`

If multiple frameworks detected, list the primary one. This is a short label, not a full description — detailed testing conventions live in `@test`.

### `{{DO_RULES}}`

5-8 bullet points from detected patterns and AGENTS.md:
- Framework best practices observed
- Typing/schema requirements
- Input validation rules
- Database query safety

### `{{DONT_RULES}}`

5-8 bullet points:
- N+1 query patterns to avoid
- Raw SQL without justification
- Business logic in controllers/routes
- Hardcoded config values
- Framework-specific anti-patterns

### `{{RELATED_FILES}}`

```
- `AGENTS.md` — Project-level conventions
- `{backend_dir}/AGENTS.md` — Backend-specific conventions (if exists)
- `{config files}` — Framework config, database config
- `{convention files}` — Any convention/style guide docs found
```
