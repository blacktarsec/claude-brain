#!/bin/bash
# Installs Brain: vault skeleton, skill, and SessionStart hook for Claude Code.
set -e
for c in jq rsync; do command -v $c >/dev/null || { echo "$c is required"; exit 1; }; done
SRC=$(cd "$(dirname "$0")" && pwd)
V=${BRAIN_VAULT:-$HOME/Brain}
C=$HOME/.claude
S=$C/settings.json

mkdir -p "$V" "$C/hooks" "$C/skills"
rsync -a --ignore-existing "$SRC/template/" "$V/"
cp "$SRC/hooks/brain.sh" "$C/hooks/brain.sh"
rm -rf "$C/skills/brain" && cp -R "$SRC/skills/brain" "$C/skills/brain"

[ -f "$S" ] || echo '{}' > "$S"
cp "$S" "$S.bak"
jq --arg v "$V" '.env.BRAIN_VAULT = $v
  | if (tostring | contains("hooks/brain.sh")) then .
    else .hooks.SessionStart += [{"hooks":[{"type":"command","command":"$HOME/.claude/hooks/brain.sh 2>/dev/null || true","timeout":10}]}] end' "$S.bak" > "$S"
echo "Brain installed. Vault: $V"
echo "Open $V as a vault in Obsidian. New Claude Code sessions will load it."
