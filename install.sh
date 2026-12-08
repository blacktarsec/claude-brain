#!/bin/bash
# Installs Cervello: vault skeleton, skill, and SessionStart hook for Claude Code.
set -e
for c in jq rsync; do command -v $c >/dev/null || { echo "$c is required"; exit 1; }; done
SRC=$(cd "$(dirname "$0")" && pwd)
V=${CERVELLO_VAULT:-$HOME/Cervello}
C=$HOME/.claude
S=$C/settings.json

mkdir -p "$V" "$C/hooks" "$C/skills"
rsync -a --ignore-existing "$SRC/template/" "$V/"
cp "$SRC/hooks/cervello.sh" "$C/hooks/cervello.sh"
rm -rf "$C/skills/cervello" && cp -R "$SRC/skills/cervello" "$C/skills/cervello"

[ -f "$S" ] || echo '{}' > "$S"
cp "$S" "$S.bak"
jq --arg v "$V" '.env.CERVELLO_VAULT = $v
  | if (tostring | contains("hooks/cervello.sh")) then .
    else .hooks.SessionStart += [{"hooks":[{"type":"command","command":"$HOME/.claude/hooks/cervello.sh 2>/dev/null || true","timeout":10}]}] end' "$S.bak" > "$S"
echo "Cervello installed. Vault: $V"
echo "Open $V as a vault in Obsidian. New Claude Code sessions will load it."
