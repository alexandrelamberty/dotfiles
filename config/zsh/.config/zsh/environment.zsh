# shellcheck shell=zsh
# Shared environment for both initial and nested interactive Zsh sessions.

# Added by LM Studio CLI (lms)
[[ -d "$HOME/.lmstudio/bin" ]] && path=("$HOME/.lmstudio/bin" $path)

# OpenCode
[[ -d "$HOME/.opencode/bin" ]] && path=("$HOME/.opencode/bin" $path)

# NVM runtime. Its completion is loaded after compinit in completion.zsh.
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"

# SSH agent: GNOME Keyring's gcr-ssh-agent, also for non-login terminals (the
# login-shell setting is in ~/.zprofile). Keep a forwarded agent when this
# machine is reached over SSH.
if [[ -S "${XDG_RUNTIME_DIR:-/run/user/$UID}/gcr/ssh" &&
      ! ( -n ${SSH_CONNECTION:-} && -S ${SSH_AUTH_SOCK:-} ) ]]; then
  export SSH_AUTH_SOCK="${XDG_RUNTIME_DIR:-/run/user/$UID}/gcr/ssh"
fi

export KUBECONFIG="${KUBECONFIG:-$HOME/.config/k3s.yaml}"

# Private addresses and variables, such as BAO_ADDR and LLAMACPP_URL
if [[ -r "$HOME/.config/secrets/environment.zsh" ]]; then
  source "$HOME/.config/secrets/environment.zsh"
fi
