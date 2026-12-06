# Aliases

alias cls="clear"
alias clsls="clear; ls"
alias clsll="clear; lsd --tree --depth 1"
alias ..="cd .."
alias ls="lsd"
alias ll="lsd --tree --depth 1"
alias la="lsd -A"
alias grep='grep --color=auto'

alias gst="git status"
alias py="python"
alias start-docker="sudo systemctl start docker"
alias stop-docker="sudo systemctl stop docker && sudo systemctl stop docker.socket && echo stopped docker.socket"

# This is a special git alias to track my config files. Meta~
alias dot='git --git-dir=$HOME/.cfg/ --work-tree=$HOME'

# Functions

lst() {
  local depth=2
  if [[ "$1" =~ ^[0-9]+$ ]]; then
    depth="$1"
    shift
  fi
  lsd --tree --depth "$depth" -I .git -I node_modules "$@"
}
