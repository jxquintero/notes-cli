# notes

A fast terminal REPL for capturing markdown notes. No dependencies to install manually — just Python and [uv](https://docs.astral.sh/uv/).

## Install

**Prerequisites:** Python 3.10+, [uv](https://docs.astral.sh/uv/getting-started/installation/)

```bash
git clone https://github.com/jxquintero/notes-cli ~/.notes
cd ~/.notes
./install.sh
```

The installer detects your shell (zsh, bash, or fish), adds `~/.local/bin` to your `PATH`, and wires up tab completion — no manual config needed. Then reload your shell:

```bash
source ~/.zshrc      # zsh
source ~/.bashrc     # bash
source ~/.config/fish/config.fish  # fish
```

Verify: `notes --help`

### With Claude Code

Open a terminal in `~/.notes` and say:

> Follow the CLAUDE.md to install this tool.

## Commands

| Command | Short | Description |
|---------|-------|-------------|
| `notes` | | New note in REPL |
| `notes list` | `l`, `ls` | List notes (newest first) |
| `notes show <n>` | `s` | Print note to stdout |
| `notes open <n>` | `o`, `edit` | Edit note in REPL |
| `notes copy <n>` | `c`, `cp` | Copy note to clipboard |
| `notes search <q>` | | Search filenames and content |
| `notes remove <n>` | `r`, `rm` | Archive note (prompts for confirm) |
| `notes help` | | Show usage |

`<n>` accepts a list index (from `notes list`), a filename, or any fragment of a name.

## REPL controls

Applies to both new notes and editing existing ones.

| Key | Action |
|-----|--------|
| Enter | Newline |
| Esc then Enter | Save and exit |
| Ctrl-C | Prompts "discard? [y/N]" — y cancels, n returns to editing |
| Ctrl-D | Cancel immediately |

The first line of a new note becomes its filename title.

## How it works

- Notes live in `~/.notes/data/` as plain markdown files (gitignored)
- Archived notes move to `~/.notes/data/archive/` — nothing is permanently deleted
- Filenames are auto-slugged from the first line: `<slug>-YYYY-MM-DD.md`
- `prompt_toolkit` is the only dependency, auto-installed by `uv` on first run
- Tab completion works on all subcommands and note names

## Shell support

| Shell | Completion | PATH setup |
|-------|-----------|------------|
| zsh | `~/.zsh/completions/_notes` | `~/.zshrc` |
| bash | `~/.local/share/bash-completion/completions/notes` | `~/.bashrc` / `~/.bash_profile` |
| fish | `~/.config/fish/completions/notes.fish` | `~/.config/fish/config.fish` |

## Uninstall

```bash
rm ~/.local/bin/notes
rm ~/.zsh/completions/_notes          # zsh
rm ~/.local/share/bash-completion/completions/notes  # bash
rm ~/.config/fish/completions/notes.fish             # fish
```
