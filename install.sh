#!/usr/bin/env bash
set -euo pipefail

AGENT="${1:-all}"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$REPO_ROOT/skills"

TARGETS=()
case "$AGENT" in
  all)
    TARGETS=(
      "$HOME/.agents/skills"
      "$HOME/.gemini/config/skills"
      "$HOME/.claude/skills"
      "$HOME/.codex/skills"
    )
    ;;
  antigravity)
    TARGETS=("$HOME/.agents/skills" "$HOME/.gemini/config/skills")
    ;;
  claude)
    TARGETS=("$HOME/.claude/skills")
    ;;
  codex)
    TARGETS=("$HOME/.codex/skills")
    ;;
  *)
    echo "Usage: ./install.sh [all|antigravity|claude|codex]"
    exit 1
    ;;
esac

for dest_base in "${TARGETS[@]}"; do
  mkdir -p "$dest_base"
  for skill_dir in "$SKILLS_SRC"/*/; do
    skill_name="$(basename "$skill_dir")"
    rm -rf "$dest_base/$skill_name"
    cp -R "$skill_dir" "$dest_base/$skill_name"
    echo "[OK] Installed $skill_name -> $dest_base/$skill_name"
  done
done

echo ""
echo "Done! Open a new chat in Antigravity, Claude Code, or Codex to use the installed skills."
