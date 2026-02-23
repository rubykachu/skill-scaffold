#!/usr/bin/env bash
set -euo pipefail

# init-cursorignore.sh
# Create an empty .cursorignore file with a header comment.
# The Agent is responsible for analyzing the project and populating rules.
# Compatible with bash 3.x (macOS default).
#
# Usage:
#   ./scripts/init-cursorignore.sh                    # auto-detect project root
#   ./scripts/init-cursorignore.sh /path/to/project   # explicit project root

PROJECT_ROOT=""

for arg in "$@"; do
  PROJECT_ROOT="$arg"
done

if [[ -z "$PROJECT_ROOT" ]]; then
  PROJECT_ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
fi

TARGET_FILE="$PROJECT_ROOT/.cursorignore"

HEADER='# .cursorignore
# Files and directories ignored by Cursor AI agent.
# Prevents token waste on large/sensitive/generated files.
# Rules already covered by .gitignore should NOT be duplicated here.
#
# Populated by skill-scaffold agent after analyzing this project.'

if [[ -f "$TARGET_FILE" ]]; then
  echo "skill-scaffold: .cursorignore already exists at $TARGET_FILE"
  read -rp "  Overwrite with empty template? [y/N] " answer
  case "$answer" in
    y|Y)
      cat > "$TARGET_FILE" <<< "$HEADER"
      echo "  ✓ .cursorignore reset (empty template)"
      ;;
    *)
      echo "  [skip] .cursorignore unchanged"
      exit 0
      ;;
  esac
else
  cat > "$TARGET_FILE" <<< "$HEADER"
  echo "skill-scaffold: ✓ .cursorignore created at $TARGET_FILE"
fi

echo ""
echo "  Next: Agent will analyze the project and populate rules."
echo "  Rules in .gitignore will NOT be duplicated."
