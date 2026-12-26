# Notes

A plain notepad with tabs that lives in the terminal. Everything you type is
saved right away, and all your notes are back when you open it again.

```
[ Shopping list × ] [ Call back about the… × ] [ ideas × ] [ + ]
──────────────────────────────────────────────────────────────────
# Shopping list                                                  ▐
- milk
- coffee

──────────────────────────────────────────────────────────────────
3 lines  ·  7 words  ·  line 1, column 1  Changed 2026-12-26 00:42
```

- Tabs named after the first line of the note, over more lines when they don't fit
- No save button: notes are ordinary Markdown files in `~/Notes`
- Closing a tab moves the note to `~/Notes/Closed`; nothing with text in it is deleted
- Syntax highlighting, search, mouse, and a scrollbar you can drag
- Follows the colors of the [Omarchy](https://omarchy.org) theme, or else those of your terminal
- English and Dutch

It is a small layer over good programs: [micro](https://micro-editor.github.io)
for the text, [tmux](https://github.com/tmux/tmux) for the tabs, and
[foot](https://codeberg.org/dnkl/foot) for the window. It keeps its settings
apart, so your own micro and tmux are left alone. foot needs Wayland; anywhere
else, run `notes-tui --inline` in the terminal you have.

## Install

On Arch Linux and Omarchy, from a copy of this repository:

```bash
./build.sh --install
```

Then open **Notes** from the app launcher, or run `notes-tui`. On Omarchy:

```bash
omarchy dock pin notes-tui   # keep it in the dock
notes-tui --omarchy-icon     # an icon in the colors of the theme
```

## Keys

| Keys | |
|---|---|
| `Ctrl+T` or `Ctrl+N` | New note |
| `Ctrl+W` | Close the note |
| `Ctrl+Tab`, `Ctrl+PageUp/PageDown` | Next or previous note |
| `Alt+1` … `Alt+9` | Go to a note |
| `Ctrl+F` | Search |
| `Ctrl+Z`, `Ctrl+Y` | Undo, redo |
| `Ctrl+C`, `Ctrl+X`, `Ctrl+V` | Copy, cut, paste |
| `Ctrl+Q` | Quit |

## Settings

All optional, in `~/.config/notes-tui/`, and read when Notes starts.

`config`:

```ini
folder = ~/Notes
language = nl          # en or nl; follows the system when left out
padding = 14x10x3x6    # window margins: left x top x right x bottom
```

`settings.json` and `bindings.json` go over the ones Notes ships for micro, in
micro's own format. `tmux.conf` is read after the one for the tab bar.

## Development

`tests/run` drives the program in a pseudo-terminal with throwaway notes, and
`./build.sh` builds the package from the last commit.

MIT licensed.
