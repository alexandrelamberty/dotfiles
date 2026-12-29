# Rofi

## Parent project

This directory is the Rofi package of the parent
[dotfiles project](../../README.md). It provides the desktop launcher, script
modes, menu workflows, and Rofi theme selection. Stow links
`.config/rofi` to `~/.config/rofi`.

## Requirements

- [GNU Stow](https://www.gnu.org/software/stow/) installs the configuration and
  public commands.
- Rofi is required to use or validate its launchers and script modes.
- Optional workflows use `tmux`, `nmcli`, `i3-msg`, `jq`, and `notify-send`.

## Install

Add `config/rofi` to `profiles/profile` and run `install.sh`, or link only this
package from the repository root:

```bash
stow --dir=config rofi
```

## Structure

- `config.rasi` registers the application launcher and script modes.
- `scripts/` holds the menus that cannot be a mode: `wifi.sh` asks for a password,
  and `scratchpad.sh` opens a single window without a menu.
- `links` lists web pages, one per line; `modes/links.sh` shows them, together
  with the private pages in `~/.config/secrets/rofi-links`.
- `modes/keys.sh` lists the i3 key bindings (Mod+F1). It is for reading:
  choosing a line only closes the menu.
- `system` lists system commands, one per line; `modes/system.sh` runs them. A
  command can ask for confirmation or open in a terminal.
- `modes/tmux.sh` opens a Tmux session. Typing a new name creates one; use
  Ctrl+Enter if the name resembles an existing session.
- `modes/bluetooth.sh` connects or disconnects a paired device (Mod+b).
- `modes/notifications.sh` lists past notifications (Mod+Shift+n). Choosing one
  shows it again.
- The built-in `ssh` mode lists the hosts of `~/.ssh/config`. Hosts opened from
  Rofi before come first.
- The Tmux and Wi-Fi menus call the shared commands of the
  [`bin`](../../bin/README.md) packages `tmux` and `system`.
- `themes/eevos.rasi` is the visual theme. Its colours come from `themes/` at the
  repository root.

## Integrations

i3 invokes Rofi for application, Tmux, window, scratchpad, system,
and Wi-Fi menus.

## Validate

```bash
rofi -show system
rofi -show tmux
```

Ctrl+Tab switches between all registered modes.
