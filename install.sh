#!/usr/bin/env bash
# Install ai-setup commands/skills/agents into a target project and substitute
# {{PLACEHOLDER}} tokens in one pass.
#
# Usage:
#   ./install.sh \
#     --target /path/to/project \
#     --tool claude|cursor|opencode|all \
#     [--conventions CLAUDE.md] \
#     [--spec-dir docs/specs/] \
#     [--plan-dir docs/plans/] \
#     [--plan-naming "<name>.plan.md"] \
#     [--src-root src/] \
#     [--dry-run]
#
# Defaults are tool-aware (e.g. AGENTS.md for opencode, CLAUDE.md for the others).

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# -------- defaults
TARGET=""
TOOL=""
CONVENTIONS=""
SPEC_DIR="docs/specs/"
PLAN_DIR="docs/plans/"
PLAN_NAMING="<NN>-<kebab-name>.md"
SRC_ROOT="src/"
DRY_RUN=0

usage() {
  sed -n '2,18p' "$0"
  exit 1
}

# -------- parse args
while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)      TARGET="$2"; shift 2 ;;
    --tool)        TOOL="$2"; shift 2 ;;
    --conventions) CONVENTIONS="$2"; shift 2 ;;
    --spec-dir)    SPEC_DIR="$2"; shift 2 ;;
    --plan-dir)    PLAN_DIR="$2"; shift 2 ;;
    --plan-naming) PLAN_NAMING="$2"; shift 2 ;;
    --src-root)    SRC_ROOT="$2"; shift 2 ;;
    --dry-run)     DRY_RUN=1; shift ;;
    -h|--help)     usage ;;
    *)             echo "Unknown arg: $1"; usage ;;
  esac
done

[[ -z "$TARGET" ]] && { echo "--target is required"; usage; }
[[ -z "$TOOL"   ]] && { echo "--tool is required (claude|cursor|opencode|all)"; usage; }
[[ ! -d "$TARGET" ]] && { echo "Target dir does not exist: $TARGET"; exit 1; }

# -------- per-tool defaults
default_conventions_for() {
  case "$1" in
    claude|cursor) echo "CLAUDE.md" ;;
    opencode)      echo "AGENTS.md" ;;
  esac
}

substitute() {
  # Edits a file in place, replacing all {{TOKEN}} occurrences.
  local file="$1" conventions="$2"
  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "    (dry-run) would substitute in $file"
    return
  fi
  # Use a portable sed approach (works on macOS and Linux)
  local tmp; tmp="$(mktemp)"
  sed \
    -e "s|{{SPEC_DIR}}|${SPEC_DIR}|g" \
    -e "s|{{PLAN_DIR}}|${PLAN_DIR}|g" \
    -e "s|{{PLAN_NAMING}}|${PLAN_NAMING}|g" \
    -e "s|{{CONVENTIONS_DOC}}|${conventions}|g" \
    -e "s|{{SRC_ROOT}}|${SRC_ROOT}|g" \
    "$file" > "$tmp"
  mv "$tmp" "$file"
}

copy_tree() {
  local src="$1" dst="$2" conventions="$3"
  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "  (dry-run) would copy $src → $dst"
  else
    mkdir -p "$dst"
    cp -R "$src"/. "$dst"/
  fi
  # Walk all .md/.ts/.json files in $dst and substitute
  while IFS= read -r f; do
    substitute "$f" "$conventions"
  done < <(find "$dst" -type f \( -name "*.md" -o -name "*.ts" -o -name "*.json" \) 2>/dev/null)
}

install_claude() {
  local conv; conv="${CONVENTIONS:-$(default_conventions_for claude)}"
  echo "→ Claude Code → $TARGET/.claude/  (conventions: $conv)"
  copy_tree "$SCRIPT_DIR/claude/commands" "$TARGET/.claude/commands" "$conv"
  # Optional: hook config
  if [[ -f "$SCRIPT_DIR/claude/settings.template.json" ]]; then
    if [[ ! -f "$TARGET/.claude/settings.json" ]]; then
      if [[ "$DRY_RUN" -eq 1 ]]; then
        echo "  (dry-run) would copy claude/settings.template.json → .claude/settings.json"
      else
        cp "$SCRIPT_DIR/claude/settings.template.json" "$TARGET/.claude/settings.json"
        substitute "$TARGET/.claude/settings.json" "$conv"
      fi
    else
      echo "  (skipped) $TARGET/.claude/settings.json already exists — merge env-protection hook manually"
    fi
  fi
}

install_cursor() {
  local conv; conv="${CONVENTIONS:-$(default_conventions_for cursor)}"
  echo "→ Cursor → $TARGET/.cursor/  (conventions: $conv)"
  copy_tree "$SCRIPT_DIR/cursor/skills" "$TARGET/.cursor/skills" "$conv"
}

install_opencode() {
  local conv; conv="${CONVENTIONS:-$(default_conventions_for opencode)}"
  echo "→ OpenCode → $TARGET/.opencode/  (conventions: $conv)"
  copy_tree "$SCRIPT_DIR/opencode/commands" "$TARGET/.opencode/commands" "$conv"
  copy_tree "$SCRIPT_DIR/opencode/agents"   "$TARGET/.opencode/agents"   "$conv"
  copy_tree "$SCRIPT_DIR/opencode/plugins"  "$TARGET/.opencode/plugins"  "$conv"
}

case "$TOOL" in
  claude)   install_claude ;;
  cursor)   install_cursor ;;
  opencode) install_opencode ;;
  all)      install_claude; install_cursor; install_opencode ;;
  *)        echo "Unknown --tool: $TOOL"; usage ;;
esac

# Offer conventions template if missing
if [[ -n "$CONVENTIONS" || "$TOOL" != "" ]]; then
  conv_path="${CONVENTIONS:-$(default_conventions_for "${TOOL%all}")}"
  conv_path="${conv_path:-CLAUDE.md}"
  if [[ ! -f "$TARGET/$conv_path" ]]; then
    echo ""
    echo "ℹ️  $TARGET/$conv_path does not exist yet."
    echo "    Copy templates/CONVENTIONS.template.md there and fill it in — every command leans on it."
  fi
fi

# Offer spec template if missing
if [[ ! -f "$TARGET/${SPEC_DIR%/}/spec-template.md" && ! -f "$TARGET/templates/spec.template.md" ]]; then
  echo ""
  echo "ℹ️  No spec template found at $TARGET/${SPEC_DIR%/}/spec-template.md"
  echo "    Copy templates/spec.template.md there so new specs follow the canonical shape."
fi

echo ""
echo "✓ Done."
