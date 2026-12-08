# Cervello

Claude's second brain. Facts, rules, plans and what was done.

## Where things are

- **memory/**: one folder per project. `~/.claude/projects/*/memory` are symlinks here.
- **plans/**: one plan per note, with checkboxes. Open items: [[To do]].
- **journal/**: one note per day: what was done, where, what is left.

## Rules

1. Before a task: search here (memory, plans, journal).
2. New lasting fact: note in `memory/<project>/` + one line in its `MEMORY.md`.
3. Multi-step work: note in `plans/`, update the checkboxes while working.
4. End of real work: 1-3 lines in today's journal.
5. Link notes with `[[name]]`.
