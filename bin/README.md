# Shared commands

## Parent project

This directory is tracked directly in the parent [dotfiles project](../README.md).
It holds command-line programs shared by several configuration packages. Each
category is a separate Stow package, but installation links every command into
the same flat public directory: `~/.local/bin`.

## Requirements

- [GNU Stow](https://www.gnu.org/software/stow/) is required to install the
  shared command package.
- Bash is required by the maintained executable scripts; individual commands
  document any additional runtime dependency in their usage output or header.

## Install

Each group is a Stow package. List `bin/<group>` in the profile, or run
`stow --dir=bin git` from the repository root.

## Structure

Each category has a source tree at `<category>/.local/bin`; Stow presents all
of them in `~/.local/bin`:

| Package | Scope |
| --- | --- |
| `dev` | Project actions |
| `files` | CSV, PDF signing, and slug helpers |
| `git` | Git repository helpers |
| `i3` | i3 window and scratchpad helpers |
| `launchers` | Browser launcher |
| `system` | Notification, network, maintenance, and theme commands |
| `tmux` | Tmux session helpers |
| `utils` | General interactive utilities |
| `video` | Video playback, capture, and background helpers |
| `webcam` | Webcam preview and streaming helpers |

Every public command uses a lower-case, hyphenated name: `verb-noun` or
`area-verb-noun`. Do not add underscores, dots, extensions, or executable test
files to a command package. Keep an application-private script alongside its
configuration instead—for example, `~/.config/tmux/scripts` or
`~/.config/rofi/scripts`.

Every public command starts with this header:

```bash
#!/usr/bin/env bash
# One-line description of the command.
```

New or materially refactored commands also use explicit error handling:

```bash
set -euo pipefail
```

## Integrations

| Area | Commands |
| --- | --- |
| Git | `git-clone`, `git-clone-personal`, `git-open-remote`, `git-switch-branch` |
| FZF | Owned by the `config/fzf` package |
| i3 | `center-window`, `scratch-list`, `scratch-toggle` |
| SSH hosts | `ssh-list-hosts` |
| Wi-Fi | `wifi-list`, `wifi-connect` |
| Notifications | `notification-paused` |
| Microphone | `microphone-status` |
| Bluetooth | `bluetooth-list`, `bluetooth-toggle` |
| VPN and Tor | `vpn-status`, `tor-status` |
| Tmux | `tmux-list-sessions`, `tmux-attach-session`, `tmux-git-session`, `tmux-kill-session` |
| Project actions | `project-actions`, `project-run` |
| Recording | `screen-record-start`, `screen-record-stop`, `screen-record-status`, `show-webcam`, `webcam-stop` |
| Shared themes | `theme` |
| Desktop launchers | `convert-video`, `launch-browser` |
| System maintenance | `system-clean`, `system-update`, `system-upgrade` |

The SSH, Wi-Fi, Tmux and scratchpad commands are the only place that knows how to
list and open these. The FZF, Rofi and Tmux menus and the bar only show the
result, so they always agree.

Component configuration should call these commands through
`~/.local/bin/<command>` or `PATH`, never through an internal repository path.
