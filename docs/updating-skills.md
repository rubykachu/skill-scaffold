# Updating & Creating Skills

## Updating skill-scaffold itself

When you pull a new version of skill-scaffold, reload it:

```
/skill-scaffold --update
```

This re-reads the SKILL.md so the AI picks up new templates and features.

## Updating individual skills

When your codebase changes (new modules, refactored architecture, updated AGENTS.md), regenerate specific skills:

```
/skill-scaffold --update frontend
/skill-scaffold --update test
/skill-scaffold --update reviewer
```

Each command re-analyzes the relevant parts of your codebase and regenerates that one skill.

### When to update

- You added a major module or changed project structure
- You updated AGENTS.md files
- A skill feels outdated or doesn't match current patterns
- You skipped a skill during initial setup and want it now (e.g., `test` or `devops`)

## Creating custom skills

Describe what you want and skill-scaffold creates the template:

```
/skill-scaffold --new "database migration skill for managing schema changes"
```

The AI will:
1. Ask 3-5 clarifying questions to understand your intent
2. Create a template (`SKILL.template.md` + `RESOLUTION.md`) in `templates/`
3. Add it to the skill catalog

Then generate it for your project:

```
/skill-scaffold --update db-migration
```

### Example

> **You:** `/skill-scaffold --new "API documentation generator from code annotations"`
>
> **AI:** A few questions to get this right:
> 1. What problem does this skill solve?
> 2. Should this be triggered directly or referenced by other skills?
> 3. What parts are project-specific vs universal?
>
> **You:** *(answers)*
>
> **AI:** Created `templates/api-docs/SKILL.template.md` and `RESOLUTION.md`. Run `/skill-scaffold --update api-docs` to generate.

## Progress tracking

Both `--init` and `--skills` create plan files in `$HOME/.cursor/plans/`. If your AI session gets interrupted mid-setup, re-run the same command — it picks up where it left off.
