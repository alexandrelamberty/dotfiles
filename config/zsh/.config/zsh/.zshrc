#!/usr/bin/env zsh
# ~/.config/zsh/.zshrc
# ZSH Main Configuration File

# Source functions 
source "$ZDOTDIR/utils.zsh"

# Environment must be available in both initial and nested shells.
zsh_add_file "environment.zsh"

# Make externally installed completion definitions available before compinit.
zsh_add_completion "zsh-users/zsh-completions"

# Load configuration files
zsh_add_file "paths.zsh"
zsh_add_file "settings.zsh"
zsh_add_file "completion.zsh"
zsh_add_file "aliases.zsh"
# Vim mode selects the key map, so the key bindings come after it.
zsh_add_file "vim-mode.zsh"
zsh_add_file "keybindings.zsh"
zsh_add_file "prompt.zsh"

# Plugins
zsh_add_plugin "zsh-users/zsh-autosuggestions" "zsh-autosuggestions.plugin.zsh"
zsh_add_plugin "hlissner/zsh-autopair" "autopair.plugin.zsh"
zsh_add_plugin "zsh-users/zsh-syntax-highlighting" "zsh-syntax-highlighting.plugin.zsh"

# opencode
export PATH="$HOME/.opencode/bin:$PATH"

# Optional settings for one device, from hosts/<name>
zsh_add_file "local.zsh"
