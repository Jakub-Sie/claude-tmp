# claude-tmp

**English** | [Polski](README.pl.md)

Launches [Claude Code](https://docs.claude.com/en/docs/claude-code) in an **empty, temporary folder**, so you can try things out quickly without cluttering your disk.

## Modes

| Command | What it does |
|---|---|
| `claude-tmp` | new empty folder in `/tmp`, kept **until you reboot** |
| `claude-tmp --delete` | new folder, deleted **immediately** after closing (also on Alt+F4 and `kill -9`), together with the conversation history |
| `claude-tmp --list` | lists kept folders; pick a number to return to the folder and its conversation (`claude --continue`) |
| `claude-tmp --help` | help |

Any other arguments are passed to `claude`, e.g. `claude-tmp --model sonnet`.

Polish aliases also work: `--usun`, `--lista`, `--pomoc`.
Messages are in Polish if your system language is Polish, otherwise in English.

On start, the terminal shows a box saying where the folder is and when it will be deleted.
Claude is always told (via `--append-system-prompt`) that the files will be deleted, so it reminds you to copy important files somewhere safe.

On every run, the script also removes conversation histories in `~/.claude/projects` that belong to folders that no longer exist.

## Installation

Requirements: Linux, bash, Claude Code installed (`claude`).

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
