# claude-tmp

[English](README.md) | **Polski**

Uruchamia [Claude Code](https://docs.claude.com/en/docs/claude-code) w **pustym, tymczasowym folderze**, żeby szybko coś przetestować bez śmiecenia na dysku.

## Tryby

| Polecenie | Co robi |
|---|---|
| `claude-tmp` | nowy pusty folder w `/tmp`, który zostaje **do restartu komputera** |
| `claude-tmp --usun` (`--delete`) | nowy folder, usuwany **od razu** po zamknięciu (także Alt+F4 i `kill -9`), razem z historią rozmowy |
| `claude-tmp --lista` (`--list`) | lista zachowanych folderów; po wybraniu numeru wracasz do folderu i rozmowy (`claude --continue`) |
| `claude-tmp --pomoc` (`--help`) | pomoc |

Pozostałe argumenty trafiają do `claude`, np. `claude-tmp --model sonnet`.

Komunikaty są po polsku, jeśli system jest po polsku; w innym przypadku po angielsku.

Po starcie w terminalu pojawia się ramka z informacją, gdzie jest folder i kiedy zniknie.
Claude zawsze dostaje (przez `--append-system-prompt`) informację, że pliki zostaną usunięte, więc przypomni o skopiowaniu ważnych plików w bezpieczne miejsce.

Przy każdym uruchomieniu skrypt usuwa też z `~/.claude/projects` historie rozmów po folderach, których już nie ma.

## Instalacja

Wymagania: Linux, bash, zainstalowany Claude Code (`claude`).

```bash
git clone https://github.com/Jakub-Sie/claude-tmp.git
cd claude-tmp
./install.sh            # polecenie + skrót w menu aplikacji
./install.sh --pulpit   # to samo + ikona na pulpicie
```

Instaluje się tylko dla bieżącego użytkownika, w `~/.local/bin`, bez sudo.
Instalator mówi po polsku, jeśli system jest po polsku; w innym przypadku po angielsku.
Odinstalowanie: `./uninstall.sh`.

## Kiedy który tryb?

- **Własny komputer:** tryb domyślny, bo przypadkowe zamknięcie okna nie kasuje pracy.
- **Komputer współdzielony** (np. pracownia szkolna) albo dane wrażliwe: `--usun`.

## Licencja

[MIT](LICENSE)
