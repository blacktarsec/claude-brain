#!/bin/bash
# SessionStart hook: links this project's Claude memory into the vault and prints the vault index.
V=${CERVELLO_VAULT:-$HOME/Cervello}
[ -d "$V" ] || exit 0
cwd=$(jq -r '.cwd // empty' 2>/dev/null); [ -n "$cwd" ] || cwd=$PWD
p=$(printf '%s' "$cwd" | sed 's/[^A-Za-z0-9]/-/g')
h=$(printf '%s' "$HOME" | sed 's/[^A-Za-z0-9]/-/g')
M=$HOME/.claude/projects/$p/memory
case $p in
  "$h") n=home ;;
  *) n=${p#"$h"-}; n=${n#-} ;;
esac
# Memory already in the vault but no link here (e.g. another computer): create the link.
if [ ! -L "$M" ] && [ -d "$V/memory/$n" ] && { [ ! -e "$M" ] || [ -z "$(ls -A "$M")" ]; }; then
  rmdir -- "$M" 2>/dev/null; mkdir -p -- "${M%/memory}" && ln -s -- "$V/memory/$n" "$M"
fi
# Memory folder with notes, not linked yet: move it into the vault and leave a link.
if [ -d "$M" ] && [ ! -L "$M" ] && [ -n "$(ls -A "$M")" ] && [ ! -e "$V/memory/$n" ]; then
  mv -- "$M" "$V/memory/$n" && ln -s -- "$V/memory/$n" "$M" && echo "Cervello: moved this project's memory to memory/$n (add it to HOME.md)."
fi
echo "=== CERVELLO ($V): search first, write after ==="
echo "This project's memory: $( [ -L "$M" ] && readlink "$M" || echo 'not linked yet')"
cat "$V/HOME.md"
exit 0
