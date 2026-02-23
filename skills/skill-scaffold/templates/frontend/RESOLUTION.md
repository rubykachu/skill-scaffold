# Frontend — Placeholder Resolution Rules

How to fill each `{{PLACEHOLDER}}` in the frontend template using detected codebase context.

## Simple Substitutions

| Placeholder | Resolution |
|-------------|------------|
| `{{DESCRIPTION}}` | "Frontend domain expertise for {detected_framework} projects. Component patterns, state management, styling, and coding standards." |
| `{{DATE}}` | Current date in YYYY-MM-DD format |
| `{{FRAMEWORK_TAG}}` | Lowercase framework name (e.g., `vue`, `react`, `angular`, `svelte`) |

## Contextual Sections

### `{{STACK_SUMMARY}}`

Generate a table of the detected frontend stack:

```
| Layer | Technology |
|-------|-----------|
| Framework | Vue 3 / React 19 / Angular 20 / ... |
| Language | TypeScript / JavaScript |
| UI Library | Quasar / MUI / Ant Design / ... |
| State | Pinia / Redux / Zustand / ... |
| CSS | Tailwind / SCSS / CSS Modules / ... |
| Build | Vite / Webpack / Turbopack / ... |
| Testing | Vitest / Jest / Cypress / ... |
```

Only include rows that are detected. Do not guess.

### `{{ARCHITECTURE_OVERVIEW}}`

Describe the frontend architecture based on detected patterns:
- Module/feature-based vs page-based organization
- Component hierarchy approach (atomic design, feature-sliced, etc.)
- Data flow patterns (props drilling, state management, event bus)
- Code splitting / lazy loading strategy

Keep to 3-5 bullet points. Base on actual code, not assumptions.

### `{{MODULE_STRUCTURE}}`

Generate a table mapping the source directories detected:

```
| Directory | Purpose | Example |
|-----------|---------|---------|
| src/components/ | Reusable UI components | Button.vue, Modal.vue |
| src/pages/ | Route-level views | Dashboard.vue |
| src/stores/ | State management | useAuthStore.ts |
| ... | ... | ... |
```

**Use actual directories and actual file examples found during detection.**

### `{{COMPONENT_PATTERNS}}`

Generate 4-6 bullet points based on detected component files:
- Script style (Options API vs Composition API, `<script setup>`, class components vs functional)
- Props/emit patterns (typed props, defineProps, PropTypes)
- Slot/children composition approach
- Component size conventions (estimated from sampling)

### `{{STATE_MANAGEMENT}}`

Generate 3-5 bullet points based on detected store files:
- Store structure pattern
- Action/mutation/getter conventions
- Naming conventions for stores
- How stores are consumed in components

### `{{STYLING_CONVENTIONS}}`

Generate 3-5 bullet points:
- CSS approach (utility-first, scoped, modules, CSS-in-JS)
- Theme/token usage
- Responsive breakpoint strategy
- Naming conventions for classes

### `{{ROUTING_PATTERNS}}`

Generate 3-4 bullet points:
- Router type (file-based, config-based)
- Route naming/nesting conventions
- Route guard / middleware patterns
- Lazy loading for routes

### `{{API_INTEGRATION}}`

Generate 3-5 bullet points:
- HTTP client (axios, fetch, generated client)
- Request/response patterns (where API calls live)
- Error handling approach
- Auth token handling

### `{{TEST_FRAMEWORK}}`

The primary frontend test framework detected from dependencies:
- React → `Jest` + `Testing Library` or `Vitest`
- Vue → `Vitest` + `Vue Test Utils` or `Cypress Component Testing`
- Angular → `Karma` + `Jasmine` or `Jest`
- Svelte → `Vitest` + `Testing Library`

If the project also has E2E tests (Cypress, Playwright), mention the unit test framework here — E2E details live in `@test`.

### `{{DO_RULES}}`

Generate 5-8 bullet points from detected patterns and AGENTS.md:
- Framework-specific best practices observed in code
- Typing requirements
- Import conventions (absolute paths, barrel exports)
- Component decomposition guidance

### `{{DONT_RULES}}`

Generate 5-8 bullet points:
- Framework-specific anti-patterns
- Import restrictions (forbidden cross-module imports)
- Style violations (inline styles when using CSS system, etc.)
- Known project-specific constraints from AGENTS.md

### `{{RELATED_FILES}}`

List key reference files for this domain:
```
- `AGENTS.md` — Project-level conventions
- `{source_dir}/AGENTS.md` — Frontend-specific conventions (if exists)
- `{config files}` — Framework config (vite.config, tsconfig, etc.)
- `{convention files}` — Any convention/style guide docs found
```
