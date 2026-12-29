# Polybar

## Parent project

This directory is the Polybar package of the parent
[dotfiles project](../../README.md). It supplies the status-bar layer started
by i3: the bars, their style, and the modules. Stow links `.config/polybar` to `~/.config/polybar`.

## Requirements

- [GNU Stow](https://www.gnu.org/software/stow/) installs the configuration.
- Polybar is required to run or validate the bars.
- Modules need `nmcli`, `dunstctl`, `pactl` and `pavucontrol`, and the commands
  of the [`bin`](../../bin/README.md) packages `i3`, `system`, `tmux` and `video`.

## Install

Add `config/polybar` to `profiles/profile` and run `install.sh`, or link only this
package from the repository root:

```bash
stow --dir=config polybar
```

## Structure

- `config.ini` defines the bars and the modules they show. The main screen has the
  bars `top` and `bottom`, and every other screen has `side`.
- `launch.sh` starts them. After connecting a screen, restart i3 with
  Mod+Shift+r.
- `modules/internal/` holds the modules that are built into Polybar, and
  `modules/custom/` those that call a command.
- Colours come from `themes/` at the repository root.
- Network cards, the CPU sensor and the battery are detected by Polybar.

## Rules for modules

1. Use a built-in module when there is one.
2. Otherwise call a command in `bin`, the same one the menus use. It prints plain
   text, and nothing when there is nothing to show, which hides the module.
3. Icons have the `highlight` colour, font 2 and a gap of 1. Values have the text
   colour. `success` is active, `warn` needs attention, `alert` is a problem or a
   recording.
4. A left click opens the menu or does the main action. A right click opens the
   settings or more details.

## Integrations

i3 starts `launch.sh`. Module clicks open Rofi menus. The `theme` command
from `bin` changes the colours.

## Validate

```bash
polybar -c ~/.config/polybar/config.ini top -l error
polybar -c ~/.config/polybar/config.ini bottom -l error
```

Each command starts a bar; close it after confirming that Polybar reports no
configuration errors.
