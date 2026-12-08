# dotfiles

Portable shell, Vim, and Hammerspoon configuration. The shell startup files
contain no usernames, absolute home-directory paths, or package-manager setup.

## Install

From this repository, link the files you want into your home directory:

```bash
ln -sfn "$PWD/dot-bashrc" "$HOME/.bashrc"
ln -sfn "$PWD/dot-bash_profile" "$HOME/.bash_profile"
ln -sfn "$PWD/dot-bash_aliases" "$HOME/.bash_aliases"
ln -sfn "$PWD/dot-bash_functions" "$HOME/.bash_functions"
ln -sfn "$PWD/dot-vimrc" "$HOME/.vimrc"

mkdir -p "$HOME/.hammerspoon"
ln -sfn "$PWD/dot-hammerspoon/init.lua" "$HOME/.hammerspoon/init.lua"
```

The Bash prompt works without the legacy `dot-bash/git-aware-prompt` module.
That module remains self-contained for configurations that still source it.

## Machine-specific prompt name

The prompt normally uses the system hostname. To show a personal name without
changing a managed computer's network identity, create `~/.bashrc.local`:

```bash
PROMPT_HOST=buffett
```

This local file is optional and is not stored in the portable dotfiles repo.
