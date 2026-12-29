#!/usr/bin/env zsh
# ~/.zprofile
# Zsh Login Shell Configuration

# SSH agent: GNOME Keyring's gcr-ssh-agent (systemd user socket). LightDM's PAM
# unlocks the login keyring with the login password, so keys whose passphrase
# is saved there load without a prompt. Outside a desktop session (TTY, SSH
# into this machine) fall back to a plain ssh-agent.
if [[ -S "${XDG_RUNTIME_DIR:-/run/user/$UID}/gcr/ssh" ]]; then
  export SSH_AUTH_SOCK="${XDG_RUNTIME_DIR:-/run/user/$UID}/gcr/ssh"
elif [[ -z ${SSH_AUTH_SOCK:-} || ! -S "$SSH_AUTH_SOCK" ]] && command -v ssh-agent >/dev/null 2>&1; then
  eval "$(ssh-agent -s)" >/dev/null
fi

# GPG agent, for GPG only (it no longer serves SSH keys).
if command -v gpgconf >/dev/null 2>&1; then
  gpgconf --launch gpg-agent >/dev/null 2>&1 || true
fi
