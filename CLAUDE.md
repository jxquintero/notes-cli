# notes CLI

A terminal REPL for capturing markdown notes. Single-file Python script using `uv run --script`.

## Install on a new machine

Prerequisites: Python 3.10+, [uv](https://docs.astral.sh/uv/getting-started/installation/).

```bash
./install.sh
```

This symlinks `notes` into `~/.local/bin/` and the zsh completion into `~/.zsh/completions/`. Make sure `~/.local/bin` is on your `PATH`.

Verify: `notes --help`

## Layout

- `notes` — the CLI script (executable, `uv run --script` shebang)
- `_notes` — zsh tab-completion for subcommands and note names
- `install.sh` — creates symlinks and the `data/` directory
- `data/` — where notes are saved (gitignored, local per machine)

## Commands

- `notes` — multiline REPL to write a new note (Esc+Enter to save)
- `notes list` — list saved notes (newest first)
- `notes open <index|name>` — open in `$EDITOR`

## Conventions

- Notes are saved as `data/<slug>-YYYY-MM-DD.md`
- `NOTES_DIR` is resolved relative to the script's own location (`Path(__file__).resolve().parent / "data"`)
- The script depends on `prompt_toolkit` via inline PEP 723 metadata — don't move deps to a requirements.txt
- Don't add destructive commands (delete/rm) without asking
