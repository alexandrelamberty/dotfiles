## Custom Completions

This directory is part of the Zsh GNU Stow package in the parent dotfiles
project. Do not install it separately.

Place standalone `_command` completion files or helper scripts in this directory.
They are automatically added to `fpath` via `completion.zsh` so any `_foo`
definitions found here become available after running `compinit`.
