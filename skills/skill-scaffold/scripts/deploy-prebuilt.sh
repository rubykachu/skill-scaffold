#!/usr/bin/env bash
set -euo pipefail

# deploy-prebuilt.sh
# Copy prebuilt skills from references/skills/ into the project's .cursor/skills/
#
# Usage:
#   ./scripts/deploy-prebuilt.sh                    # auto-detect project root
#   ./scripts/deploy-prebuilt.sh /path/to/project   # explicit project root
#   ./scripts/deploy-prebuilt.sh --dry-run           # preview without copying

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCAFFOLDER_DIR="$(dirname "$SCRIPT_DIR")"
REFERENCES_DIR="$SCAFFOLDER_DIR/references/skills"

DRY_RUN=false
PROJECT_ROOT=""

for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=true ;;
    *) PROJECT_ROOT="$arg" ;;
  esac
done

if [[ -z "$PROJECT_ROOT" ]]; then
  PROJECT_ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
fi

TARGET_DIR="$PROJECT_ROOT/.cursor/skills"

if [[ ! -d "$REFERENCES_DIR" ]]; then
  echo "Error: references/skills/ not found at $REFERENCES_DIR"
  exit 1
fi

echo "skill-scaffold: deploy prebuilt skills"
echo "  from: $REFERENCES_DIR"
echo "  to:   $TARGET_DIR"
echo ""

COPIED=0
SKIPPED=0
OVERWRITTEN=0

for skill_dir in "$REFERENCES_DIR"/*/; do
  [[ -d "$skill_dir" ]] || continue

  skill_name="$(basename "$skill_dir")"
  target_skill_dir="$TARGET_DIR/$skill_name"

  if [[ -d "$target_skill_dir" ]]; then
    if [[ "$DRY_RUN" == true ]]; then
      echo "  [exists] $skill_name → would skip (use --force to overwrite)"
      SKIPPED=$((SKIPPED + 1))
      continue
    fi

    read -rp "  $skill_name already exists. Overwrite? [y/N/d(diff)] " answer
    case "$answer" in
      y|Y)
        rm -rf "$target_skill_dir"
        OVERWRITTEN=$((OVERWRITTEN + 1))
        ;;
      d|D)
        diff -rq "$skill_dir" "$target_skill_dir" 2>/dev/null || true
        read -rp "  Overwrite $skill_name? [y/N] " answer2
        if [[ "$answer2" != "y" && "$answer2" != "Y" ]]; then
          echo "  [skip] $skill_name"
          SKIPPED=$((SKIPPED + 1))
          continue
        fi
        rm -rf "$target_skill_dir"
        OVERWRITTEN=$((OVERWRITTEN + 1))
        ;;
      *)
        echo "  [skip] $skill_name"
        SKIPPED=$((SKIPPED + 1))
        continue
        ;;
    esac
  fi

  if [[ "$DRY_RUN" == true ]]; then
    echo "  [copy]  $skill_name"
  else
    mkdir -p "$target_skill_dir"
    for src_file in "$skill_dir"*; do
      dest_name="$(basename "$src_file")"
      if [[ "$dest_name" == "SKILL.template.md" ]]; then
        dest_name="SKILL.md"
      fi
      cp -r "$src_file" "$target_skill_dir/$dest_name"
    done
    echo "  ✓ $skill_name"
  fi
  COPIED=$((COPIED + 1))
done

echo ""
echo "Done: $COPIED copied, $SKIPPED skipped, $OVERWRITTEN overwritten"

if [[ "$DRY_RUN" == true ]]; then
  echo "(dry run — no files were changed)"
fi
