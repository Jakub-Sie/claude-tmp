# claude-tmp

**English** | [Polski](README.pl.md)

Launches [Claude Code](https://docs.claude.com/en/docs/claude-code) in an **empty, temporary folder**, so you can try things out quickly without cluttering your disk.

## Modes

| Command | What it does |
|---|---|
| `claude-tmp` | new empty folder in `/tmp`, kept **until you reboot** ¹ |
| `claude-tmp --delete` | new folder, deleted **immediately** after closing (also on Alt+F4 and `kill -9`), together with everything Claude Code stored about it locally (see below) |
| `claude-tmp --list` | lists your kept folders (only folders owned by you); pick a number to return to the folder and its conversation (`claude --continue`) |
| `claude-tmp --help` | help |

Any other arguments are passed to `claude`, e.g. `claude-tmp --model sonnet`.

Polish aliases also work: `--usun`, `--lista`, `--pomoc`.
Messages are in Polish if your system language is Polish, otherwise in English.

On start, the terminal shows a box saying where the folder is and when it will be deleted.
Claude is told (via `--append-system-prompt`) which mode it is in and when the files will be deleted, and is asked to remind you to copy important files somewhere safe.

¹ Linux and macOS clear `/tmp` on boot. Many systems also delete old files from `/tmp` while running: most systemd distributions (e.g. Arch, Fedora, Debian 13) after 10 days, macOS after 3 days of not being used. Ubuntu clears it only on boot.

**Where folders are created:** on Linux in `$TMPDIR` or `/tmp`; on macOS always in `/tmp`, because macOS's `$TMPDIR` (`/var/folders/...`) is not cleared on reboot. You can choose another place with `CLAUDE_TMP_ROOT=/path claude-tmp`.

## What gets deleted

Claude Code keeps data about a folder not only in the folder itself. When a temporary folder is deleted, the script also removes, for that folder:

- the conversation history (`~/.claude/projects/<folder>`),
- your typed prompts (lines for that folder in `~/.claude/history.jsonl`),
- the folder's entry in `~/.claude.json`,
- session data in `~/.claude/file-history`, `session-env` and `todos`,
- pasted text in `~/.claude/paste-cache` that is no longer used by any other prompt.

This happens right after closing in `--delete` mode, and on every run for folders that no longer exist (e.g. after a reboot). Cleaning `history.jsonl` and `~/.claude.json` requires `python3` (on macOS it comes with the Command Line Tools: `xcode-select --install`); without it only the conversation history is removed.

> **Note:** this only cleans **this computer**. What you send to Claude is processed by Anthropic according to your account's data policy; deleting local files does not change that. Do not enter sensitive personal data (e.g. student data) unless your organization's rules allow it.

## Installation

Requirements: **any Linux distribution or macOS**, bash (the macOS built-in bash 3.2 is enough; on Alpine: `apk add bash`), Claude Code installed (`claude`), `python3` recommended.

Tested on Arch, Debian, Ubuntu, Fedora, openSUSE Tumbleweed and Alpine (also without `python3`). The desktop icon works in GNOME, KDE Plasma, Xfce, Cinnamon, MATE and other desktops that follow the freedesktop.org standard; the localized desktop folder (e.g. `~/Pulpit`) is detected automatically.

```bash
git clone https://github.com/Jakub-Sie/claude-tmp.git
cd claude-tmp
./install.sh             # command + application menu shortcut
./install.sh --desktop   # the same + desktop icon
```

On Linux you get an application menu shortcut (right-click it for `--delete` and `--list`); `--desktop` adds an icon on the desktop.
On macOS `--desktop` creates `Claude Code (temporary).command` on the Desktop, which opens in Terminal on double-click. If `~/.local/bin` is not in your `PATH`, the installer shows the line to add to `~/.zshrc`.

Installs for the current user only, into `~/.local/bin`, no sudo needed.
The installer speaks Polish if your system language is Polish, otherwise English.
Uninstall: `./uninstall.sh`.

## Which mode when?

- **Your own computer:** default mode, so accidentally closing the window doesn't destroy your work.
- **Shared computer** (e.g. a school computer lab) or sensitive data: `--delete`.

## License

[MIT](LICENSE)
