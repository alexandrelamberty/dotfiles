# Vim configuration

This directory contains configuration files for Vim, a highly configurable text editor used for efficient text editing.

## Requirements

This configuration is deployed from the parent dotfiles project with
[GNU Stow](https://www.gnu.org/software/stow/).

## Installation

List `config/vim` in the profile, or run `stow --dir=config vim` from the
repository root.

This script will back up any existing `~/.vimrc` file in your home directory, remove it, and then create a new symbolic link to the configuration files in this directory.

In Vim, the configuration file is `init.vim`, which is placed in the `~/.vim/` directory. The installation script will also handle this setup.

## References

- <https://www.vim.org/>
