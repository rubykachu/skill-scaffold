Major release with breaking changes.

### Added

- Core orchestration skill (`SKILL.md`) with command routing: `--init`, `--start`, `--update`, `--update <skill>`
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
