_notes_complete() {
  local cur prev
  cur="${COMP_WORDS[COMP_CWORD]}"
  prev="${COMP_WORDS[COMP_CWORD-1]}"

  case "$prev" in
    show|s|open|edit|o|copy|cp|c|remove|rm|r)
      local notes_dir="$HOME/.notes/data"
      if [[ -d "$notes_dir" ]]; then
        local files
        files=$(ls "$notes_dir"/*.md 2>/dev/null | xargs -I{} basename {} .md 2>/dev/null)
        COMPREPLY=($(compgen -W "$files" -- "$cur"))
      fi
      return
      ;;
  esac

  if [[ "$COMP_CWORD" -eq 1 ]]; then
    COMPREPLY=($(compgen -W "list ls l show s open edit o copy cp c search remove rm r help" -- "$cur"))
  fi
}

complete -F _notes_complete notes
