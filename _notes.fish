function __notes_files
    set notes_dir "$HOME/.notes/data"
    if test -d $notes_dir
        for f in $notes_dir/*.md
            test -f $f && basename $f .md
        end
    end
end

set -l cmds list ls l show s open edit o copy cp c search remove rm r help

complete -c notes -f -n "not __fish_seen_subcommand_from $cmds" -a list   -d 'list saved notes'
complete -c notes -f -n "not __fish_seen_subcommand_from $cmds" -a ls     -d 'list saved notes'
complete -c notes -f -n "not __fish_seen_subcommand_from $cmds" -a l      -d 'list saved notes'
complete -c notes -f -n "not __fish_seen_subcommand_from $cmds" -a show   -d 'print note to stdout'
complete -c notes -f -n "not __fish_seen_subcommand_from $cmds" -a s      -d 'print note to stdout'
complete -c notes -f -n "not __fish_seen_subcommand_from $cmds" -a open   -d 'edit a note in the REPL'
complete -c notes -f -n "not __fish_seen_subcommand_from $cmds" -a edit   -d 'edit a note in the REPL'
complete -c notes -f -n "not __fish_seen_subcommand_from $cmds" -a o      -d 'edit a note in the REPL'
complete -c notes -f -n "not __fish_seen_subcommand_from $cmds" -a copy   -d 'copy note to clipboard'
complete -c notes -f -n "not __fish_seen_subcommand_from $cmds" -a cp     -d 'copy note to clipboard'
complete -c notes -f -n "not __fish_seen_subcommand_from $cmds" -a c      -d 'copy note to clipboard'
complete -c notes -f -n "not __fish_seen_subcommand_from $cmds" -a search -d 'search note content'
complete -c notes -f -n "not __fish_seen_subcommand_from $cmds" -a remove -d 'archive a note'
complete -c notes -f -n "not __fish_seen_subcommand_from $cmds" -a rm     -d 'archive a note'
complete -c notes -f -n "not __fish_seen_subcommand_from $cmds" -a r      -d 'archive a note'
complete -c notes -f -n "not __fish_seen_subcommand_from $cmds" -a help   -d 'show usage'

complete -c notes -f -n '__fish_seen_subcommand_from show s open edit o copy cp c remove rm r' -a '(__notes_files)'
