#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

mkdir -p ~/.local/bin
ln -sf "$REPO_DIR/notes" ~/.local/bin/notes

mkdir -p ~/.zsh/completions
ln -sf "$REPO_DIR/_notes" ~/.zsh/completions/_notes

mkdir -p "$REPO_DIR/data"

echo "installed: notes -> ~/.local/bin/notes"
echo "installed: _notes -> ~/.zsh/completions/_notes"
echo "run 'notes --help' to get started"
