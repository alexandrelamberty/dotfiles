#!/usr/bin/env zsh
#
# FZF configuration for Zsh
# -----------------------------------------------------------------------------

# Make a user-local FZF available before probing for it or sourcing integration.
if [[ -d "$HOME/.fzf/bin" && ":$PATH:" != *":$HOME/.fzf/bin:"* ]]; then
  path=("$HOME/.fzf/bin" $path)
fi

# Load FZF's built-in Zsh integration only when ZLE is available. This keeps
# non-TTY shell checks and scripts quiet while preserving terminal bindings.
typeset -g FZF_ZLE_AVAILABLE=0
if [[ -o interactive && -t 0 && -t 1 ]] && command -v fzf >/dev/null 2>&1; then
  FZF_ZLE_AVAILABLE=1
  source <(fzf --zsh)
fi

# Local modules can now override built-in completion, widgets, and aliases.
source "$HOME/.config/fzf/core/helpers.zsh"
source "$HOME/.config/fzf/core/env.zsh"
[[ -r "$HOME/.local/state/dotfiles/theme/fzf.zsh" ]] && source "$HOME/.local/state/dotfiles/theme/fzf.zsh"
source "$HOME/.config/fzf/core/completion.zsh"
source "$HOME/.config/fzf/core/preview.zsh"

for command_file in "$HOME"/.config/fzf/commands/*.zsh(N); do
  source "$command_file"
done

for widget in "$HOME"/.config/fzf/widgets/*.zsh(N); do
  source "$widget"
done

for cmp in "$HOME"/.config/fzf/completers/*.zsh(N); do
  source "$cmp"
done


# -------------------------------------------------------------------
# Quality-of-life aliases
# -------------------------------------------------------------------

(( FZF_ZLE_AVAILABLE )) && alias ff='fzf-file-widget' # native FZF file widget
alias fcd='fzf-cd'                        # directory jump (Ctrl-g is the widget)
alias fps='fzf-ps'                        # fuzzy ps kill
alias fman='fzf-man'                      # select and show a manual page
alias fssh='fzf-ssh'                      # select and connect to an SSH host
alias fgb='fzf-git-branch'
alias fgl='fzf-git-log'
alias frg='fzf-rg'
alias ftmux='fzf-tmux-session'
alias fkc='fzf-kube-use-context'
alias fsu='fzf-systemd-unit'
