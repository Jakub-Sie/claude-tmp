# claude-tmp

[English](README.md) | **Polski**

Uruchamia [Claude Code](https://docs.claude.com/en/docs/claude-code) w **pustym, tymczasowym folderze**, żeby szybko coś przetestować bez śmiecenia na dysku.

## Tryby

| Polecenie | Co robi |
|---|---|
| `claude-tmp` | nowy pusty folder w `/tmp` (lub `$TMPDIR`), który zostaje **do restartu komputera** ¹ |
| `claude-tmp --usun` (`--delete`) | nowy folder, usuwany **od razu** po zamknięciu (także Alt+F4 i `kill -9`), razem ze wszystkim, co Claude Code zapisał o nim lokalnie (patrz niżej) |
| `claude-tmp --lista` (`--list`) | lista Twoich zachowanych folderów (tylko tych, których jesteś właścicielem); po wybraniu numeru wracasz do folderu i rozmowy (`claude --continue`) |
| `claude-tmp --pomoc` (`--help`) | pomoc |

Pozostałe argumenty trafiają do `claude`, np. `claude-tmp --model sonnet`.

Komunikaty są po polsku, jeśli system jest po polsku; w innym przypadku po angielsku.

Po starcie w terminalu pojawia się ramka z informacją, gdzie jest folder i kiedy zniknie.
Claude zawsze dostaje (przez `--append-system-prompt`) informację, że pliki zostaną usunięte, więc przypomni o skopiowaniu ważnych plików w bezpieczne miejsce.

¹ Ubuntu i większość dystrybucji czyści `/tmp` przy starcie systemu; niektóre usuwają też stare pliki z `/tmp` w trakcie pracy.

## Co jest usuwane

Claude Code zapisuje dane o folderze nie tylko w nim samym. Po usunięciu folderu tymczasowego skrypt usuwa też, dla tego folderu:

- historię rozmowy (`~/.claude/projects/<folder>`),
- wpisane polecenia (linie tego folderu w `~/.claude/history.jsonl`),
- wpis folderu w `~/.claude.json`,
- dane sesji w `~/.claude/file-history`, `session-env` i `todos`,
- wklejone teksty w `~/.claude/paste-cache`, których nie używa już żadne inne polecenie.

W trybie `--usun` dzieje się to zaraz po zamknięciu, a przy każdym uruchomieniu także dla folderów, których już nie ma (np. po restarcie). Czyszczenie `history.jsonl` i `~/.claude.json` wymaga `python3`; bez niego usuwana jest tylko historia rozmowy.

> **Uwaga:** to sprząta tylko **ten komputer**. To, co wysyłasz do Claude, jest przetwarzane przez Anthropic zgodnie z zasadami Twojego konta; usunięcie plików lokalnych tego nie zmienia. Nie wpisuj wrażliwych danych osobowych (np. danych uczniów), jeśli zasady Twojej organizacji na to nie pozwalają.

## Instalacja

Wymagania: Linux (narzędzia GNU, bash 4+), zainstalowany Claude Code (`claude`), zalecany `python3`. macOS nie jest obsługiwany.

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
