# # # # # # # # # # #
# Tomás Di Leo      #
# zsh configuration #
# # # # # # # # # # #

export PATH="$HOME/.local/bin:$PATH"
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"

if [ -d ~/.zsh.d ]; then
    for file in ~/.zsh.d/*.bash; do
        [ -r "$file" ] && source "$file"
    done
fi

eval "$(starship init zsh)"
