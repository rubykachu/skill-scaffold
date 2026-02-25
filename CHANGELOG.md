<!-- CHANGELOG RULES (for AI agents)
- Version source of truth: `skills/skill-scaffold/SKILL.md` frontmatter field `version:`
  Always read that file first to get the current version before adding a new entry.
- Format: Keep Changelog (https://keepachangelog.com)
- Order: Newest version on top
- Version header: ## [version] - YYYY-MM-DD
- Categories: Added, Changed, Fixed, Removed (only use what applies)
- Each entry: one line, starts with verb, no period at end
- Be specific: name the file/skill/template affected
- No fluff: "Added X" not "We have added X to improve Y"
- Link breaking changes to migration notes if any
-->

# Changelog

## [1.0.0] - 2026-02-23

### Added

- Core orchestration skill (`SKILL.md`) with command routing: `--init`, `--agents`, `--skills`, `--update`, `--update <skill>`
- Prebuilt skills: `brainstorming`, `multi-agent-brainstorming`, `agents-md-generator`
- Domain skill templates: `frontend`, `backend`, `test`, `devops` (each with `SKILL.template.md` + `RESOLUTION.md`)
- Workflow skill templates: `apply`, `reviewer`, `pr-description`
- `deploy-prebuilt.sh` script for copying prebuilt skills to target project
- `init-cursorignore.sh` script for creating `.cursorignore`
- Progress tracking via `$HOME/.cursor/plans/` with context recovery
- Codebase detection logic (stack, project type, modules, DevOps)
- Skill catalog with recommendations by project type
- Validation phase: completeness, cross-skill consistency, AGENTS.md consistency
- README.md (user guide)
- AGENTS.md (agent guide)
