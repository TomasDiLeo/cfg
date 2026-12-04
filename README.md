# Dotfiles — CachyOS & Zsh Setup

Personal dotfiles managed on **CachyOS** using a **bare Git repository** (`~/.cfg`) with `--work-tree=$HOME` so configuration files stay in place without symlinks or `.git` clutter in `~`.

## Installed Tools & Environment

* **OS:** CachyOS
* **Shell:** Zsh (`~/.zshenv`, `~/.zshrc`, `~/.zsh.d/`)
* **Prompt:** Starship (`starship init zsh`)
* **Directory Listing:** `lsd`
* **Containers:** Docker (`dockerd` / `containerd` via `systemd` and `start-docker`)

## Installation

Clone the repo like this
```
git clone --bare <url> $HOME/.cfg
```

Define the bare-repo helper in your Zsh configuration (for example in `~/.zsh.d/aliases.bash` or `~/.zshrc`):
```zsh
alias dot='git --git-dir=$HOME/.cfg/ --work-tree=$HOME'
dot config --local status.showUntrackedFiles no
```

Run checkout
```zsh
dot checkout
```

If dot checkout does not work, make sure to backup and delete default zsh files like `.zshrc`

Change your default shell if necessary
```zsh
chsh -s $(which zsh)
exec zsh
```

### Usage

Example
```zsh
dot status
dot add ~/.zshrc ~/.zshenv ~/.zsh.d/
dot commit -m "Update Zsh configuration"
dot push
```
