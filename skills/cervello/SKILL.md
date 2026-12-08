---
name: cervello
description: Use the Cervello Obsidian vault as Claude's long-term memory. Use at the start of any real task (search the vault for memories, plans and journal entries about it), whenever a durable fact, decision or user preference comes up (save it), when work spans several steps (keep a plan note with checkboxes), and when finishing real work (write a journal line). Also use when the user says "remember", "what did we do", "where were we", or asks about past sessions.
---

# Cervello

Cervello ("brain" in Italian) is an Obsidian vault that holds Claude's memory across sessions, projects and computers.
The vault path is in `$CERVELLO_VAULT` (set in `~/.claude/settings.json`, default `~/Cervello`). The SessionStart hook already printed the path, `HOME.md` and this project's memory folder.

## Layout

- `HOME.md`: index of the vault. Short. Links to every project's memory index.
- `memory/<project>/`: one folder per project. Each `~/.claude/projects/*/memory` is a symlink here, so Claude Code's auto-memory loads it by itself.
  - `MEMORY.md`: one line per memory: `- [Title](file.md) — hook`.
  - `<slug>.md`: one fact per file.
- `plans/`: one note per multi-step plan, with `- [ ]` checkboxes. Open items across projects go in `plans/To do.md`.
- `journal/YYYY-MM-DD.md`: one note per day. 1-3 lines per piece of work.

## Before a task

1. Search: `grep -ril "<keyword>" "$CERVELLO_VAULT"/{memory,plans,journal}`.
2. Read only the notes that match. Do not load the whole vault.
3. Memories describe the past. Check that files, flags and paths they name still exist before relying on them.

## Saving a memory

Save facts that will still matter next session: who the user is, preferences, corrections, decisions, project constraints, pointers to external resources.
Do not save what the code, git history or README already records, or what matters only to this conversation.

Format:

```markdown
---
name: short-kebab-slug
description: one line, used to decide relevance later
metadata:
  type: user | feedback | project | reference
---

The fact. For feedback and project notes add:
**Why:** the reason.
**How to apply:** when and how to use it.
Related: [[other-slug]]
```

Then add one line to that folder's `MEMORY.md`. Before writing, check for a note that already covers it: update it instead of duplicating. Delete notes that turned out wrong. Write dates as absolute dates, never "yesterday".

## Plans

For work with several steps, create `plans/<Name>.md` with a goal line and checkboxes. Tick them as you go. Leftovers go to `plans/To do.md`.

## Journal

After real work (not a quick question), append to `journal/YYYY-MM-DD.md`:

```markdown
- <project>: what was done, where (path), what is left. [[related-note]]
```

## Rules

- Link notes with `[[name]]` so Obsidian's graph and backlinks work.
- Keep `HOME.md` and every `MEMORY.md` short: they load into context every session.
- Never store secrets (passwords, tokens, keys) in the vault.
