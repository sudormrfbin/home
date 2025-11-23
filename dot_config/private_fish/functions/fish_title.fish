function fish_title \
    --description "Set title to current folder and shell name" \
    --argument-names last_command

    set --local current_folder (prompt_pwd --full-length-dirs=2)
    # set --local current_command (status current-command 2>/dev/null; or echo $_)[1] # we use index to ignore extraneous item, see #360

    # set --local prompt "$current_folder: $last_command $pure_symbol_title_bar_separator $current_command"
    test -z "$last_command"; and set last_command fish
    set --local prompt "$last_command: $current_folder"

    # if test -z "$last_command"
    #     set prompt "$current_folder $pure_symbol_title_bar_separator $current_command"
    # end

    echo $prompt
end
