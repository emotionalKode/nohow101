#!/usr/bin/env bash
set -euo pipefail

REPO_URL="${NOHOW101_REPO:-https://github.com/emotionalKode/nohow101.git}"
CACHE_DIR="${NOHOW101_HOME:-$HOME/.nohow101}"
MARKER_START="<!-- nohow101:start -->"
MARKER_END="<!-- nohow101:end -->"

TARGET_ANTIGRAVITY=false
TARGET_CODEX=false
TARGET_CLAUDE=false
TARGET_GEMINI=false
TARGET_CURSOR=false
EXPLICIT_TARGET=false

usage() {
  cat <<'EOF'
nohow101 installer — sync and configure nohow101 + /how across AI coding agents.

Usage:
  install.sh [options]

Options:
  --all           Install for all supported agents
  --antigravity   Install plugin for Antigravity (~/.gemini/config/plugins/nohow101)
  --codex         Install skills + global AGENTS.md rule for OpenAI Codex (~/.codex)
  --claude        Install skills + global CLAUDE.md rule for Claude Code (~/.claude)
  --gemini        Install skills + global GEMINI.md rule for Gemini CLI (~/.gemini)
  --cursor        Install skills for Cursor (~/.cursor/skills)
  -h, --help      Show this help message

If no agent flag is passed, the script auto-detects installed agents on your machine.
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --all)
      TARGET_ANTIGRAVITY=true
      TARGET_CODEX=true
      TARGET_CLAUDE=true
      TARGET_GEMINI=true
      TARGET_CURSOR=true
      EXPLICIT_TARGET=true
      shift
      ;;
    --antigravity) TARGET_ANTIGRAVITY=true; EXPLICIT_TARGET=true; shift ;;
    --codex)       TARGET_CODEX=true; EXPLICIT_TARGET=true; shift ;;
    --claude)      TARGET_CLAUDE=true; EXPLICIT_TARGET=true; shift ;;
    --gemini)      TARGET_GEMINI=true; EXPLICIT_TARGET=true; shift ;;
    --cursor)      TARGET_CURSOR=true; EXPLICIT_TARGET=true; shift ;;
    -h|--help)     usage; exit 0 ;;
    *)
      echo "Unknown option: $1" >&2
      usage
      exit 1
      ;;
  esac
done

# Locate source directory: use local repo if run from inside it, otherwise clone/pull from GitHub.
SCRIPT_DIR=""
if [[ -n "${BASH_SOURCE[0]:-}" && -f "${BASH_SOURCE[0]}" ]]; then
  CANDIDATE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  if [[ -f "$CANDIDATE_DIR/plugin.json" && -d "$CANDIDATE_DIR/skills/nohow101" ]]; then
    SCRIPT_DIR="$CANDIDATE_DIR"
  fi
fi

if [[ -z "$SCRIPT_DIR" ]]; then
  if [[ -d "$CACHE_DIR/.git" ]]; then
    echo "Updating nohow101 from $REPO_URL..."
    git -C "$CACHE_DIR" pull --ff-only
  else
    echo "Cloning nohow101 from $REPO_URL..."
    rm -rf "$CACHE_DIR"
    git clone --depth 1 "$REPO_URL" "$CACHE_DIR"
  fi
  SCRIPT_DIR="$CACHE_DIR"
fi

# Auto-detect installed agents when no explicit flag is given.
if [[ "$EXPLICIT_TARGET" == false ]]; then
  [[ -d "$HOME/.gemini/config" ]] && TARGET_ANTIGRAVITY=true
  [[ -d "$HOME/.codex" ]]         && TARGET_CODEX=true
  [[ -d "$HOME/.claude" ]]        && TARGET_CLAUDE=true
  [[ -d "$HOME/.gemini" ]]        && TARGET_GEMINI=true
  [[ -d "$HOME/.cursor" ]]        && TARGET_CURSOR=true
fi

# Upsert a marked rule block into a markdown file without overwriting user rules.
upsert_rule_block() {
  local target_file="$1"
  local skill_ref="$2"
  local rule_body
  rule_body="$(cat "$SCRIPT_DIR/rules/AGENTS.md")"
  rule_body="${rule_body//skills\/nohow101\/SKILL.md/$skill_ref}"

  mkdir -p "$(dirname "$target_file")"
  python3 - "$target_file" "$MARKER_START" "$MARKER_END" "$rule_body" <<'PY'
import pathlib, sys

path = pathlib.Path(sys.argv[1])
start, end, body = sys.argv[2], sys.argv[3], sys.argv[4].strip()
block = f"{start}\n{body}\n{end}\n"

if path.exists():
    text = path.read_text(encoding="utf-8")
    if start in text and end in text:
        before = text.split(start, 1)[0].rstrip()
        after = text.split(end, 1)[1].lstrip()
        parts = [p for p in (before, block.strip(), after) if p]
        new_text = "\n\n".join(parts) + "\n"
    else:
        new_text = (text.rstrip() + "\n\n" + block) if text.strip() else block
else:
    new_text = block

path.write_text(new_text, encoding="utf-8")
PY
}

install_skills_to() {
  local skills_dir="$1"
  mkdir -p "$skills_dir"
  rm -rf "$skills_dir/nohow101" "$skills_dir/how"
  cp -R "$SCRIPT_DIR/skills/nohow101" "$skills_dir/nohow101"
  cp -R "$SCRIPT_DIR/skills/how" "$skills_dir/how"
}

if [[ "$TARGET_ANTIGRAVITY" == true ]]; then
  AGY_DIR="$HOME/.gemini/config/plugins/nohow101"
  mkdir -p "$(dirname "$AGY_DIR")"
  if [[ -d "$AGY_DIR/.git" ]]; then
    git -C "$AGY_DIR" pull --ff-only
  else
    rm -rf "$AGY_DIR"
    cp -R "$SCRIPT_DIR" "$AGY_DIR"
  fi
  echo "[Antigravity] Installed plugin to $AGY_DIR"
fi

if [[ "$TARGET_CODEX" == true ]]; then
  install_skills_to "$HOME/.codex/skills"
  upsert_rule_block "$HOME/.codex/AGENTS.md" "$HOME/.codex/skills/nohow101/SKILL.md"
  echo "[Codex] Installed skills (\$nohow101, \$how) and auto-explain rule in ~/.codex/AGENTS.md"
fi

if [[ "$TARGET_CLAUDE" == true ]]; then
  install_skills_to "$HOME/.claude/skills"
  upsert_rule_block "$HOME/.claude/CLAUDE.md" "$HOME/.claude/skills/nohow101/SKILL.md"
  echo "[Claude Code] Installed skills (/nohow101, /how) and auto-explain rule in ~/.claude/CLAUDE.md"
fi

if [[ "$TARGET_GEMINI" == true ]]; then
  install_skills_to "$HOME/.gemini/skills"
  upsert_rule_block "$HOME/.gemini/GEMINI.md" "$HOME/.gemini/skills/nohow101/SKILL.md"
  echo "[Gemini CLI] Installed skills and auto-explain rule in ~/.gemini/GEMINI.md"
fi

if [[ "$TARGET_CURSOR" == true ]]; then
  install_skills_to "$HOME/.cursor/skills"
  echo "[Cursor] Installed skills to ~/.cursor/skills"
fi

echo "Done! Restart your agent session if needed to pick up the new skills and rules."
