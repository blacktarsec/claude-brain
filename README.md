# Cervello

A second brain for Claude Code, kept in an Obsidian vault.

Claude Code forgets everything between sessions, except a small auto-memory folder per project, hidden in `~/.claude/projects/`. Cervello ("brain" in Italian) moves that memory into one Obsidian vault you can read, edit, link and sync, and adds plans and a daily journal on top.

## What you get

- **One vault for all projects.** Each project's `~/.claude/projects/*/memory` becomes a symlink to `memory/<project>/` in the vault. Claude Code still loads it as usual.
- **A SessionStart hook** that links new projects automatically, relinks them on another computer, and prints the vault index at the start of every session.
- **A skill** that tells Claude how to use the vault: search before a task, save lasting facts, keep plans with checkboxes, write a journal line after real work.
- **Plain Markdown.** Open it in Obsidian for the graph and backlinks, sync it with Syncthing, git or anything else.

```
Cervello/
├── HOME.md          index, printed every session
├── memory/<project>/ one fact per note + MEMORY.md index
├── plans/           one plan per note, "To do.md" for open items
└── journal/         YYYY-MM-DD.md, what was done and what is left
```

## Install

Requires Claude Code, `bash`, `jq` and `rsync` (macOS or Linux).

```bash
git clone https://github.com/blacktarsec/cervello.git
cd cervello
./install.sh                              # vault in ~/Cervello
CERVELLO_VAULT=~/Documents/Brain ./install.sh   # or pick a path
```

The installer:

1. creates the vault from `template/` (never overwrites existing files);
2. copies the skill to `~/.claude/skills/cervello` and the hook to `~/.claude/hooks/cervello.sh`;
3. sets `env.CERVELLO_VAULT` and adds the SessionStart hook in `~/.claude/settings.json` (backup in `settings.json.bak`).

Then open the vault folder in Obsidian and start a new Claude Code session.

## How it works

On every session start the hook:

- finds this project's memory folder in `~/.claude/projects/<path>/memory`;
- if it has notes and is not linked yet, moves it to `memory/<project>/` and leaves a symlink;
- if the vault already has that project but this computer has no link, creates the link;
- prints `HOME.md`, so Claude sees the index right away.

The project name is the project path relative to your home folder, with every non-alphanumeric character turned into `-` (e.g. `~/code/my-app` → `memory/code-my-app`).

## Syncing across computers

Sync the vault folder (Syncthing, iCloud, git…). Install Cervello on each computer with the same vault path relative to home: the hook relinks projects on its own.

## Privacy

The vault holds what Claude learns about you and your projects. Keep it private: do not push your vault to a public repo. The skill tells Claude never to store secrets there.

## Uninstall

Remove the hook entry and `env.CERVELLO_VAULT` from `~/.claude/settings.json`, delete `~/.claude/skills/cervello` and `~/.claude/hooks/cervello.sh`. To get memory back in place, replace each symlink in `~/.claude/projects/*/memory` with its folder from the vault.

## License

MIT
