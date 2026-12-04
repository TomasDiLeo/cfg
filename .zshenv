typeset -U path PATH

[ -r "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
[ -r "$HOME/.deno/env" ] && . "$HOME/.deno/env"

path=(
  $HOME/.local/bin
  $path
)

if [ -n "$XDG_RUNTIME_DIR" ]; then
  export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
fi
