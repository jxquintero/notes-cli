#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
DETECTED_SHELL="$(basename "${SHELL:-}")"

# ── binary ────────────────────────────────────────────────────────────────────
mkdir -p ~/.local/bin
ln -sf "$REPO_DIR/notes" ~/.local/bin/notes
mkdir -p "$REPO_DIR/data"
echo "installed: notes → ~/.local/bin/notes"

# ── helpers ───────────────────────────────────────────────────────────────────
append_if_missing() {
  local file="$1" line="$2"
  mkdir -p "$(dirname "$file")"
  touch "$file"
  grep -qF "$line" "$file" || printf '\n%s\n' "$line" >> "$file"
}

# Insert $line before the first line matching $pattern (uses python3, already required)
insert_before_if_missing() {
  local file="$1" pattern="$2" line="$3"
  python3 - "$file" "$pattern" "$line" <<'PY'
import sys, re, pathlib
f, pattern, line = pathlib.Path(sys.argv[1]), sys.argv[2], sys.argv[3]
t = f.read_text() if f.exists() else ''
if line not in t:
    new_t = re.sub(pattern, line + '\n' + r'\g<0>', t, count=1)
    if new_t != t:
        f.write_text(new_t)
PY
}

PATH_EXPORT='export PATH="$HOME/.local/bin:$PATH"'

# ── zsh ───────────────────────────────────────────────────────────────────────
install_zsh() {
  local rc="$HOME/.zshrc"
  local fpath_line='fpath=(~/.zsh/completions $fpath)'

  mkdir -p ~/.zsh/completions
  ln -sf "$REPO_DIR/_notes" ~/.zsh/completions/_notes

  touch "$rc"
  # fpath must come before compinit; for Oh My Zsh that means before source oh-my-zsh.sh
  if grep -q 'source.*oh-my-zsh\.sh' "$rc"; then
    insert_before_if_missing "$rc" 'source.*oh-my-zsh\.sh' "$fpath_line"
  else
    append_if_missing "$rc" "$fpath_line"
  fi
  append_if_missing "$rc" "$PATH_EXPORT"

  echo "configured: zsh  (~/.zshrc + ~/.zsh/completions/_notes)"
  echo "  → run: source ~/.zshrc"
}

# ── bash ──────────────────────────────────────────────────────────────────────
install_bash() {
  local comp_dir="$HOME/.local/share/bash-completion/completions"
  mkdir -p "$comp_dir"
  cp "$REPO_DIR/_notes.bash" "$comp_dir/notes"

  # macOS ships without .bashrc; prefer .bash_profile there
  local rc="$HOME/.bashrc"
  [[ "$(uname)" == "Darwin" && ! -f "$HOME/.bashrc" ]] && rc="$HOME/.bash_profile"

  append_if_missing "$rc" "$PATH_EXPORT"
  # Fallback source in case bash-completion v2 isn't wired up
  append_if_missing "$rc" "source \"$comp_dir/notes\" 2>/dev/null || true"

  echo "configured: bash ($rc + $comp_dir/notes)"
  echo "  → run: source $rc"
}

# ── fish ──────────────────────────────────────────────────────────────────────
install_fish() {
  local comp_dir="$HOME/.config/fish/completions"
  mkdir -p "$comp_dir"
  cp "$REPO_DIR/_notes.fish" "$comp_dir/notes.fish"

  local rc="$HOME/.config/fish/config.fish"
  append_if_missing "$rc" 'fish_add_path "$HOME/.local/bin"'

  echo "configured: fish ($comp_dir/notes.fish)"
  echo "  → restart fish or run: source ~/.config/fish/config.fish"
}

# ── dispatch ──────────────────────────────────────────────────────────────────
case "$DETECTED_SHELL" in
  zsh)  install_zsh ;;
  bash) install_bash ;;
  fish) install_fish ;;
  *)
    echo "shell '$DETECTED_SHELL' not recognized — manually add to PATH:"
    echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
    ;;
esac
