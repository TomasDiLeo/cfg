# # # # # # # # # # #
# Tomás Di Leo      #
# zsh configuration #
# # # # # # # # # # #

if [ -d ~/.zsh.d ]; then
    for file in ~/.zsh.d/*.bash; do
        [ -r "$file" ] && source "$file"
    done
fi

eval "$(starship init zsh)"
