# Tomas' zsh configuration

## Requirements

Minimal requirements:
- zsh
- starship
- lsd
- git

Eventually:
- nvim (TomasDiLeo repo)
- ... you will know when you miss it (check `.zsh.d/aliases.bash` and `.zshenv`)

## Setup

```zsh
# Clone the repo with your favorite url
git clone --bare <this-repo-url> $HOME/.cfg

# Add this temporary alias or source the .zshrc file, it has the alias
alias dot='git --git-dir=$HOME/.cfg/ --work-tree=$HOME'

# Prevent all files from tracking
dot config --local status.showUntrackedFiles no

# Checkout files
dot checkout

#If previous step fails, you may have an active .zshrc or related file, please delete

# Change your default shell if needed
chsh -s $(which zsh)

# I usually use Konsole with a custom profile, you may need to configure there too
```

## Working with the dot command

Working with the dot command is exactly like git

```zsh
dot status
dot add your-untracked-config-files
dot commit -m "message"
dot push
```

