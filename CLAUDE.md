# notes CLI

A terminal REPL for capturing markdown notes. Single-file Python script using `uv run --script`.

## Install on a new machine

Prerequisites: Python 3.10+, [uv](https://docs.astral.sh/uv/getting-started/installation/).

```bash
./install.sh
```

The installer detects the current shell, patches the rc file with PATH and completion config, and creates symlinks. Verify: `notes --help`

## Layout

```
notes          — the CLI (single Python file, uv run --script shebang)
install.sh     — shell detection, symlinks, rc patching
_notes         — zsh tab-completion (fpath autoload, compdef)
_notes.bash    — bash tab-completion (complete -F)
_notes.fish    — fish tab-completion (complete -c)
data/          — saved notes, gitignored, local per machine
data/archive/  — archived notes (notes remove moves here, never deletes)
```

## Commands

| Command | Short | Does |
|---------|-------|------|
| `notes` | | New note REPL |
| `notes list` | `l`, `ls` | List notes newest-first |
| `notes show <n>` | `s` | Print to stdout |
| `notes open <n>` | `o`, `edit` | Edit in REPL, pre-filled |
| `notes copy <n>` | `c`, `cp` | Copy to clipboard |
| `notes search <q>` | | Search filenames + content |
| `notes remove <n>` | `r`, `rm` | Archive with confirm prompt |

## Key internals

- `NOTES_DIR` / `ARCHIVE_DIR` — resolved from the script's own path via `Path(__file__).resolve()`, so symlinks work correctly; don't hardcode `~/.notes`
- `resolve_note(target)` — the central lookup used by every command that takes a note argument; handles index, exact filename, `.md`-less name, and fragment matching
- `list_notes()` — returns notes sorted by mtime descending; drives both the list display and the index lookup
- `unique_path(base)` — appends `-2`, `-3`, etc. if a filename already exists; used on save and archive
- `copy_to_clipboard()` — uses lazy imports (`platform`, `subprocess`) to avoid adding top-level imports for an optional capability

## Adding a new command

Touch these five things, in order:

1. **`notes`** — add `cmd_<name>()` function
2. **`notes` `main()`** — add `elif cmd in ("name", "alias"):` branch
3. **`notes` `usage()`** — add a line to the help text
4. **`_notes`** — add to `subcommands` array and to the `case` pattern if it takes a note argument
5. **`_notes.bash`** — add to the `case` pattern and the `compgen -W` word list
6. **`_notes.fish`** — add `complete` lines and update the subcommand `$cmds` variable

If the command takes a note name argument, add it to the note-name completion case in all three completion files.

## Conventions

- Notes are saved as `data/<slug>-YYYY-MM-DD.md`
- The script depends on `prompt_toolkit` via inline PEP 723 metadata — don't move deps to a `requirements.txt`
- Keep new imports local (inside functions) unless they're used at module level — `platform` and `subprocess` are only needed for clipboard
- `remove` / archive commands must prompt for confirmation before acting — don't skip this
- The edit REPL uses a yellow `edit>` prompt to distinguish it from the green `new note>` prompt
- There are no dot-commands (`.save`, `.cancel`, `.help` are gone) — the REPL is plain text only
- Ctrl-C prompts "discard? [y/N]"; answering n re-enters the REPL (with original content for edits, empty for new)
- Ctrl-D cancels silently — it's a deliberate close-input signal, no confirm needed
- The first line of a note is its title/slug; `save_note()` takes no title override

## Testing completions after changes

```bash
source ~/.zshrc   # reload zsh completions
notes <Tab>       # should show all subcommands
notes o <Tab>     # should show note names
```
