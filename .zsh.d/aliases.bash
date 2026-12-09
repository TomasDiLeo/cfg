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

#Octavo

alias dev="git checkout develop; git pull"
alias dapp-bash="docker exec -it docker-app-1 bash"
alias new-specs="git diff --name-only --diff-filter=AM develop...HEAD -- 'spec/**/*_spec.rb'"
alias new-specs-a='(git diff --name-only --diff-filter=AM develop -- "spec/**/*_spec.rb"; git ls-files --others --exclude-standard -- "spec/**/*_spec.rb") | sort -u'
alias staged-specs="git diff --cached --name-only --diff-filter=AM -- 'spec/**/*_spec.rb'"
alias new-files="git diff --name-only --diff-filter=AM develop...HEAD"
alias fixme="rg -i \"FIXME\(tomi\)\" --trim"
alias clip="xclip -selection clipboard"
alias sshload="[ -z \"\$SSH_AUTH_SOCK\" ] && eval \"\$(ssh-agent -s)\"; ssh-add ~/.ssh/id_ed25519"

#Boludeces

alias sl="sl -e"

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

newfiles() {
    git diff --name-only --diff-filter=AM develop...HEAD -- "$1"
}

octavo() {
  local DOCKER="$HOME/dev/eighthfloor/docker"
  local CODE="$HOME/dev/eighthfloor"
  local SERVICE="docker-app-1"

  code "$CODE"

  cd "$DOCKER" || return

  docker compose up -d

  echo "Iniciando Octavo..."
  while [ "$(docker inspect "$SERVICE" -f '{{.State.Running}}')" != "true" ]; do
    sleep 0.5
  done

  cd ..

  docker exec -it "$SERVICE" bash
}

title() {
  echo $'\033]30;'$*$'\007'
}

