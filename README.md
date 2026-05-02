# notes

A fast terminal REPL for capturing markdown notes. No dependencies to install manually — just Python and [uv](https://docs.astral.sh/uv/).

## Install

### Prerequisites

- Python 3.10+
- [uv](https://docs.astral.sh/uv/getting-started/installation/) — `curl -LsSf https://astral.sh/uv/install.sh | sh`
- `~/.local/bin` on your `PATH` — add to your shell rc if needed:
  ```bash
  export PATH="$HOME/.local/bin:$PATH"
  ```

### Setup

```bash
git clone <your-repo-url> ~/.notes
cd ~/.notes
./install.sh
```

That's it. The install script symlinks the CLI and zsh completion into place.

### With Claude Code

Open a terminal in `~/.notes` and tell Claude:

> Follow the CLAUDE.md to install this tool.

## Usage

```bash
# Write a new note (multiline editor, Esc+Enter to save)
notes

# List all notes
notes list

# Open a note by number or name fragment
notes open 1
notes open gitlab
```

### REPL controls

| Key              | Action              |
|------------------|---------------------|
| Enter            | newline             |
| Esc then Enter   | save and exit       |
| `.save [title]`  | save with title     |
| `.cancel`        | discard and exit    |
| `.help`          | show help           |
| Ctrl-C / Ctrl-D  | cancel              |

## How it works

- Notes are saved as markdown files in `data/` (gitignored, local per machine)
- Filenames: `<slugified-title>-YYYY-MM-DD.md`
- The script uses `uv run --script` so `prompt_toolkit` is auto-installed on first run
- Zsh tab-completion works for subcommands and note names

## Uninstall

```bash
rm ~/.local/bin/notes
rm ~/.zsh/completions/_notes
```
