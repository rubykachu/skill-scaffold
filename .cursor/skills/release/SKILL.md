---
name: release
description: "Create GitHub release with semantic versioning. Auto-generates release title and notes from SKILL.md version and CHANGELOG.md. Use when ready to publish a new version."
version: 1.0.0
created: 2026-02-23
platforms: [cursor, claude-code]
category: workflow
tags: [release, github, versioning, deployment]
risk: safe
---

# release

## Purpose

Automate GitHub release creation with proper semantic versioning. Reads version from `skills/skill-scaffold/SKILL.md`, extracts release notes from `CHANGELOG.md`, and generates ready-to-run `gh` commands.

## When to Use

- User says "create release", "publish release", "tag new version", "/release"
- Ready to publish a new version to GitHub
- After updating CHANGELOG.md with new version entry

---

## Workflow

### Step 1: Read Version

Read `skills/skill-scaffold/SKILL.md` frontmatter field `version:` to get the current version.

Example:
```yaml
version: 1.0.0
```

This is the source of truth for versioning (as documented in CHANGELOG.md rules).

### Step 2: Validate Version Format

Ensure version follows Semantic Versioning 2.0.0 (https://semver.org):

- Format: `MAJOR.MINOR.PATCH` (e.g., `1.0.0`, `2.1.3`)
- Optional prerelease: `1.0.0-alpha.1`, `1.0.0-beta`, `1.0.0-rc.1`
- Optional build metadata: `1.0.0+20130313144700`

If version is invalid, stop and inform user.

### Step 3: Extract Release Notes

Read `CHANGELOG.md` and extract the entry for the current version.

Look for the section:
```markdown
## [version] - YYYY-MM-DD

### Added
- ...

### Changed
- ...
```

Extract everything from `## [version]` until the next `## [` line (or end of file if this is the first version).

### Step 4: Generate Release Title

Format: `skill-scaffold v{version}`

Examples:
- `skill-scaffold v1.0.0`
- `skill-scaffold v1.2.0`
- `skill-scaffold v2.0.0-beta.1`

### Step 5: Format Release Notes

Take the extracted CHANGELOG content and format it for GitHub release:

1. Remove the version header line (`## [version] - date`)
2. Keep all category sections (Added, Changed, Fixed, Removed)
3. Add a brief intro line at the top (optional, based on version type):
   - Major (X.0.0): "Major release with breaking changes."
   - Minor (X.Y.0): "New features and improvements."
   - Patch (X.Y.Z): "Bug fixes and minor improvements."
   - Prerelease: "Prerelease version for testing."

Example formatted notes:
```markdown
New features and improvements.

### Added
- Core orchestration skill with command routing
- Prebuilt skills: brainstorming, multi-agent-brainstorming, agents-md-generator
- Domain skill templates: frontend, backend, test, devops
- README.md and AGENTS.md documentation

### Changed
- Updated agents-md-generator workflow to reduce token usage
```

### Step 6: Check GitHub CLI Authentication

Display these commands for user to check auth status:

```bash
# Check if gh CLI is installed
gh --version

# Check authentication status
gh auth status
```

If not authenticated, provide setup command:

```bash
# Authenticate with GitHub
gh auth login
```

### Step 7: Generate Release Command

Provide the ready-to-run command in a code block:

```bash
gh release create v{version} \
  --title "{release_title}" \
  --notes "{release_notes}"
```

**Important formatting rules:**
- Escape double quotes in release notes with backslash: `\"`
- Use `\n` for newlines in `--notes` string
- If notes are long (>500 chars), save to file in `/tmp` with filename: base name + version + `-release-` + YYYYMMDD (e.g. `release-notes-1.0.0-release-20260225.md`):

```bash
# Save release notes to /tmp: release-notes-{version}-release-YYYYMMDD.md
NOTES_FILE="/tmp/release-notes-{version}-release-$(date +%Y%m%d).md"
cat > "$NOTES_FILE" << 'EOF'
{release_notes}
EOF

# Create release with notes from file
gh release create v{version} \
  --title "{release_title}" \
  --notes-file "$NOTES_FILE"
```

### Step 8: Provide Complete Instructions

Display to user:

```
Ready to create GitHub release for skill-scaffold v{version}

Prerequisites:
  1. Ensure you have gh CLI installed
  2. Authenticate if needed

Check authentication:
```bash
gh auth status
```

If not authenticated:
```bash
gh auth login
```

Create release:
```bash
{generated_command}
```

After release is created:
  - Visit: https://github.com/{owner}/{repo}/releases
  - Verify release notes and version tag
  - Share release URL with users
```

Replace `{owner}` and `{repo}` with actual GitHub repository information (read from `.git/config` or ask user if not detected).

---

## Advanced Options

If user wants to customize the release:

### Add Assets

```bash
gh release create v{version} \
  --title "{title}" \
  --notes "{notes}" \
  path/to/asset1.zip path/to/asset2.tar.gz
```

### Mark as Prerelease

```bash
gh release create v{version} \
  --title "{title}" \
  --notes "{notes}" \
  --prerelease
```

### Mark as Latest

```bash
gh release create v{version} \
  --title "{title}" \
  --notes "{notes}" \
  --latest
```

### Draft Release (Don't Publish Yet)

```bash
gh release create v{version} \
  --title "{title}" \
  --notes "{notes}" \
  --draft
```

---

## Error Handling

| Error | Solution |
|-------|----------|
| `gh: command not found` | Install GitHub CLI: `brew install gh` (macOS) or see https://cli.github.com |
| `authentication required` | Run `gh auth login` |
| `release already exists` | Version tag already exists. Bump version in SKILL.md or delete existing release |
| `not a git repository` | Must be run from inside the project git repository |
| Invalid version format | Update `version:` in SKILL.md to follow semver (e.g., `1.0.0`) |

---

## Key Principles

- **Single source of truth** — Version always comes from `skills/skill-scaffold/SKILL.md`
- **Changelog-driven** — Release notes extracted from CHANGELOG.md, never fabricated
- **Copy-paste friendly** — All commands ready to run, no manual editing needed
- **Validate first** — Check version format and changelog entry before generating commands
- **User control** — Agent generates commands, user executes them (never auto-execute release commands)
