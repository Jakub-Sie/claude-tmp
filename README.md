# claude-tmp

**English** | [Polski](README.pl.md)

Launches [Claude Code](https://docs.claude.com/en/docs/claude-code) in an **empty, temporary folder**, so you can try things out quickly without cluttering your disk.

## Modes

| Command | What it does |
|---|---|
| `claude-tmp` | new empty folder in `/tmp` (or `$TMPDIR`), kept **until you reboot** ¹ |
| `claude-tmp --delete` | new folder, deleted **immediately** after closing (also on Alt+F4 and `kill -9`), together with everything Claude Code stored about it locally (see below) |
| `claude-tmp --list` | lists your kept folders (only folders owned by you); pick a number to return to the folder and its conversation (`claude --continue`) |
| `claude-tmp --help` | help |

Any other arguments are passed to `claude`, e.g. `claude-tmp --model sonnet`.

Polish aliases also work: `--usun`, `--lista`, `--pomoc`.
Messages are in Polish if your system language is Polish, otherwise in English.

On start, the terminal shows a box saying where the folder is and when it will be deleted.
Claude is always told (via `--append-system-prompt`) that the files will be deleted, so it reminds you to copy important files somewhere safe.

¹ Ubuntu and most distributions clear `/tmp` on boot; some also delete old files from `/tmp` while the system is running.

## What gets deleted

Claude Code keeps data about a folder not only in the folder itself. When a temporary folder is deleted, the script also removes, for that folder:

- the conversation history (`~/.claude/projects/<folder>`),
- your typed prompts (lines for that folder in `~/.claude/history.jsonl`),
- the folder's entry in `~/.claude.json`,
- session data in `~/.claude/file-history`, `session-env` and `todos`,
- pasted text in `~/.claude/paste-cache` that is no longer used by any other prompt.

This happens right after closing in `--delete` mode, and on every run for folders that no longer exist (e.g. after a reboot). Cleaning `history.jsonl` and `~/.claude.json` requires `python3`; without it only the conversation history is removed.

> **Note:** this only cleans **this computer**. What you send to Claude is processed by Anthropic according to your account's data policy; deleting local files does not change that. Do not enter sensitive personal data (e.g. student data) unless your organization's rules allow it.

## Installation

Requirements: Linux (GNU tools, bash 4+), Claude Code installed (`claude`), `python3` recommended. macOS is not supported.

```bash
git clone https://github.com/Jakub-Sie/claude-tmp.git
cd claude-tmp
./install.sh             # command + application menu shortcut
./install.sh --desktop   # the same + desktop icon
```

Installs for the current user only, into `~/.local/bin`, no sudo needed.
The installer speaks Polish if your system language is Polish, otherwise English.
Uninstall: `./uninstall.sh`.

## Which mode when?

- **Your own computer:** default mode, so accidentally closing the window doesn't destroy your work.
- **Shared computer** (e.g. a school computer lab) or sensitive data: `--delete`.

## License

[MIT](LICENSE)
