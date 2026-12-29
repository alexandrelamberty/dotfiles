# ~/.zshrc
# ZSH Configuration 

# Set ZDOTDIR to point to the config directory.
# Some terminals may export ZDOTDIR=$HOME, which would make this file source
# itself forever.
if [[ -z ${ZDOTDIR:-} || ${ZDOTDIR:A} == ${HOME:A} ]]; then
  export ZDOTDIR="${XDG_CONFIG_HOME:-$HOME/.config}/zsh"
fi

# Source the main zshrc file
[[ -r "$ZDOTDIR/.zshrc" && ${ZDOTDIR}/.zshrc:A != ${(%):-%N}:A ]] && source "$ZDOTDIR/.zshrc"
