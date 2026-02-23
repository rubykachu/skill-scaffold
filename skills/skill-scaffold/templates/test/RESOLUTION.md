# Test — Placeholder Resolution Rules

How to fill each `{{PLACEHOLDER}}` in the test template using detected codebase context.

## Simple Substitutions

| Placeholder | Resolution |
|-------------|------------|
| `{{DESCRIPTION}}` | "Testing domain expertise for this project. Test frameworks, file organization, factories, mocking patterns, and conventions for {detected test types}." |
| `{{DATE}}` | Current date in YYYY-MM-DD format |
| `{{TEST_FRAMEWORK_TAGS}}` | Comma-separated tags from detected frameworks (e.g., `rspec, capybara, factory-bot` or `jest, testing-library, cypress`) |
| `{{LANG}}` | Primary test language (e.g., `ruby`, `typescript`, `python`) |

## Contextual Sections

### `{{TEST_STACK}}`

Table of detected test tools:

```
| Layer | Technology |
|-------|-----------|
| Unit Test Framework | RSpec / Jest / Vitest / pytest / Go test / ... |
| Integration | Capybara / Supertest / httpx / ... |
| E2E | Cypress / Playwright / Selenium / ... |
| Factories | FactoryBot / Faker / Fishery / factory_boy / ... |
| Mocking | RSpec mocks / Jest mocks / unittest.mock / ... |
| Coverage | SimpleCov / Istanbul / coverage.py / ... |
| CI Runner | GitHub Actions / GitLab CI / CircleCI / ... |
```

**How to detect:** Read dependency files (`Gemfile`, `package.json`, `requirements.txt`, etc.) for test-related packages. Check CI config for test commands.

### `{{TEST_TYPES}}`

Table of test types present in the project:

```
| Type | Framework | Location | When to Use |
|------|-----------|----------|-------------|
| Unit | RSpec | spec/models/, spec/services/ | Business logic, validations |
| Request | RSpec | spec/requests/ | API endpoint behavior |
| System/E2E | Capybara | spec/system/ | User flows, browser tests |
| ... | ... | ... | ... |
```

**How to detect:** Scan test directories for organizational patterns. Read test helper/config files (`spec_helper.rb`, `jest.config.*`, `conftest.py`).

### `{{TEST_DIRECTORY_STRUCTURE}}`

Key directories only (follow Structure Section Rules from agents-md-generator):

```
spec/                          # or test/, tests/, __tests__/
├── models/                    # unit tests for data models
├── services/                  # unit tests for business logic
├── requests/                  # API integration tests
├── factories/                 # FactoryBot definitions
├── support/                   # shared helpers, custom matchers
├── ...                        # other test directories
```

**How to detect:** List the test root directory. Highlight directories that define test organization.

### `{{FILE_NAMING}}`

3-5 bullet points:
- Test file naming convention (e.g., `*_spec.rb`, `*.test.ts`, `test_*.py`)
- Test file placement relative to source (mirror structure vs co-located)
- Factory/fixture file naming
- Helper/support file naming

**How to detect:** Sample 5-10 test files across different directories. Extract naming patterns.

### `{{TEST_ORGANIZATION}}`

3-5 bullet points:
- How tests are grouped (by model, by feature, by layer)
- Describe/context/it nesting conventions
- Shared examples or shared contexts usage
- Setup/teardown patterns (before/after hooks, let blocks)

**How to detect:** Read 3-5 test files to extract the nesting and organization style.

### `{{FACTORIES_FIXTURES}}`

3-5 bullet points:
- Factory vs fixture approach (which one the project uses)
- Factory definition patterns (traits, sequences, associations)
- How test data is created in tests (build vs create, fixture loading)
- Shared factory conventions

**How to detect:** Read factory/fixture directory. Sample 3-5 factory definitions.

### `{{MOCKING_PATTERNS}}`

3-5 bullet points:
- Mocking library used
- What gets mocked (external services, time, database)
- Stubbing conventions
- When to mock vs when to use real implementations

**How to detect:** Search test files for mock/stub/double/spy usage patterns.

### `{{ASSERTION_PATTERNS}}`

3-4 bullet points:
- Assertion style (expect/should/assert)
- Custom matchers (if any)
- Response/status code assertion patterns
- JSON response assertion patterns

**How to detect:** Sample assertion lines from test files.

### `{{GOOD_TEST_EXAMPLE}}`

A real test from the codebase that exemplifies good testing practice. Choose one that shows:
- Proper setup (factory usage, let blocks)
- Clear test description
- Focused assertion

### `{{BAD_TEST_EXAMPLE}}`

A constructed anti-pattern based on observed code, showing what to avoid:
- Multiple unrelated assertions in one test
- Testing implementation details
- Hardcoded test data instead of factories

### `{{DO_RULES}}`

5-8 bullet points from detected patterns and AGENTS.md:
- Test naming conventions
- Factory/fixture usage requirements
- Setup/teardown patterns
- Coverage expectations
- CI-specific requirements

### `{{DONT_RULES}}`

5-8 bullet points:
- Don't skip tests without explanation
- Don't test private methods directly
- Don't hardcode IDs or dates
- Don't create test data outside factories
- Framework-specific anti-patterns

### `{{RUN_COMMANDS}}`

```
| Command | Purpose |
|---------|---------|
| `bundle exec rspec` | Run all specs |
| `bundle exec rspec spec/models/` | Run model specs only |
| `bundle exec rspec spec/file_spec.rb:42` | Run specific test at line |
| ... | ... |
```

**How to detect:** Check `Makefile`, `package.json` scripts, `Rakefile`, CI config for test commands.

### `{{RELATED_FILES}}`

```
- `AGENTS.md` — Project-level conventions
- `{test_dir}/AGENTS.md` — Test-specific conventions (if exists)
- `{test_config}` — Test framework config (spec_helper.rb, jest.config.ts, conftest.py)
- `{factory_dir}/` — Factory/fixture definitions
- `{ci_config}` — CI test pipeline config
```
