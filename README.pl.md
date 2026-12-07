# claude-tmp

[English](README.md) | **Polski**

Uruchamia [Claude Code](https://docs.claude.com/en/docs/claude-code) w **pustym, tymczasowym folderze**, żeby szybko coś przetestować bez śmiecenia na dysku.

## Tryby

| Polecenie | Co robi |
|---|---|
| `claude-tmp` | nowy pusty folder w `/tmp`, który zostaje **do restartu komputera** ¹ |
| `claude-tmp --usun` (`--delete`) | nowy folder, usuwany **od razu** po zamknięciu (także Alt+F4 i `kill -9`), razem ze wszystkim, co Claude Code zapisał o nim lokalnie (patrz niżej) |
| `claude-tmp --lista` (`--list`) | lista Twoich zachowanych folderów (tylko tych, których jesteś właścicielem); po wybraniu numeru wracasz do folderu i rozmowy (`claude --continue`) |
| `claude-tmp --pomoc` (`--help`) | pomoc |

Pozostałe argumenty trafiają do `claude`, np. `claude-tmp --model sonnet`.

Komunikaty są po polsku, jeśli system jest po polsku; w innym przypadku po angielsku.

Po starcie w terminalu pojawia się ramka z informacją, gdzie jest folder i kiedy zniknie.
Claude dostaje (przez `--append-system-prompt`) informację, w jakim jest trybie i kiedy pliki zostaną usunięte, oraz prośbę, żeby przypominał o skopiowaniu ważnych plików w bezpieczne miejsce.

¹ Linux i macOS czyszczą `/tmp` przy starcie systemu. Wiele systemów usuwa też stare pliki z `/tmp` w trakcie pracy: większość dystrybucji z systemd (np. Arch, Fedora, Debian 13) po 10 dniach, macOS po 3 dniach nieużywania. Ubuntu czyści `/tmp` tylko przy starcie.

**Gdzie powstają foldery:** na Linuksie w `$TMPDIR` lub `/tmp`; na macOS zawsze w `/tmp`, bo macOS-owy `$TMPDIR` (`/var/folders/...`) nie jest czyszczony przy restarcie. Inne miejsce możesz wybrać przez `CLAUDE_TMP_ROOT=/ścieżka claude-tmp`.

## Co jest usuwane

Claude Code zapisuje dane o folderze nie tylko w nim samym. Po usunięciu folderu tymczasowego skrypt usuwa też, dla tego folderu:

- historię rozmowy (`~/.claude/projects/<folder>`),
- wpisane polecenia (linie tego folderu w `~/.claude/history.jsonl`),
- wpis folderu w `~/.claude.json`,
- dane sesji w `~/.claude/file-history`, `session-env` i `todos`,
- wklejone teksty w `~/.claude/paste-cache`, których nie używa już żadne inne polecenie.

W trybie `--usun` dzieje się to zaraz po zamknięciu, a przy każdym uruchomieniu także dla folderów, których już nie ma (np. po restarcie). Czyszczenie `history.jsonl` i `~/.claude.json` wymaga `python3` (na macOS jest w narzędziach Command Line Tools: `xcode-select --install`); bez niego usuwana jest tylko historia rozmowy.

> **Uwaga:** to sprząta tylko **ten komputer**. To, co wysyłasz do Claude, jest przetwarzane przez Anthropic zgodnie z zasadami Twojego konta; usunięcie plików lokalnych tego nie zmienia. Nie wpisuj wrażliwych danych osobowych (np. danych uczniów), jeśli zasady Twojej organizacji na to nie pozwalają.

## Instalacja

Wymagania: **dowolna dystrybucja Linuksa lub macOS**, bash (wbudowany w macOS bash 3.2 wystarczy; na Alpine: `apk add bash`), zainstalowany Claude Code (`claude`), zalecany `python3`.

Przetestowane na Arch, Debian, Ubuntu, Fedora, openSUSE Tumbleweed i Alpine (także bez `python3`). Ikona na pulpicie działa w GNOME, KDE Plasma, Xfce, Cinnamon, MATE i innych środowiskach zgodnych ze standardem freedesktop.org; przetłumaczony folder pulpitu (np. `~/Pulpit`) jest wykrywany automatycznie.

```bash
git clone https://github.com/Jakub-Sie/claude-tmp.git
cd claude-tmp
./install.sh            # polecenie + skrót w menu aplikacji
./install.sh --pulpit   # to samo + ikona na pulpicie
```

Na Linuksie powstaje skrót w menu aplikacji (prawy klik daje `--usun` i `--lista`); `--pulpit` dodaje ikonę na pulpicie.
Na macOS `--pulpit` tworzy na biurku plik `Claude Code (tymczasowy).command`, który po dwukliku otwiera się w Terminalu. Jeśli `~/.local/bin` nie jest w `PATH`, instalator pokaże linię do dopisania w `~/.zshrc`.

Instaluje się tylko dla bieżącego użytkownika, w `~/.local/bin`, bez sudo.
Instalator mówi po polsku, jeśli system jest po polsku; w innym przypadku po angielsku.
Odinstalowanie: `./uninstall.sh`.

## Kiedy który tryb?

- **Własny komputer:** tryb domyślny, bo przypadkowe zamknięcie okna nie kasuje pracy.
- **Komputer współdzielony** (np. pracownia szkolna) albo dane wrażliwe: `--usun`.

## Licencja

[MIT](LICENSE)
