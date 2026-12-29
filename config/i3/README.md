# i3

## Parent project

This directory is the i3 package of the parent
[dotfiles project](../../README.md). It provides the X11 window-manager layer:
workspace profiles, window placement, startup programs, appearance, and key
bindings. The Stow package links `.config/i3` to `~/.config/i3`.

## Requirements

- [GNU Stow](https://www.gnu.org/software/stow/) installs this package.
- i3 is required to use or validate the configuration.
- The `bin`, Polybar, and Rofi packages are needed for the integrated startup
  commands and menu bindings.

## Install

Add `config/i3` to `profiles/profile` and run `install.sh`, or link only this
package from the repository root:

```bash
stow --dir=config i3
```

## Structure

- `config` includes the other files: startup, appearance, window rules and key
  bindings. Programs start in `exec.conf` only.
- `workspaces.conf` holds the workspace names and their screens, shared by every
  device. It includes `workspace-bindings.conf`.
- `host.conf` is optional and comes from `hosts/<name>`.
- `window-assignments.conf` maps application classes to literal workspace
  names. i3 does not expand `$ws…` variables in `assign` targets.
- `scripts/` contains the i3-resurrect save and restore helpers, and `volume-up`,
  which stops at 100%. The volume keys need `pactl`.

## Integrations

i3 launches Polybar and invokes Rofi menus for applications,
Tmux sessions, windows, and scratchpads. It also uses shared commands from the
parent `bin` package, including `welcome` and `center-window`.

Install the `bin`, `polybar`, and `rofi` packages alongside i3 for these
bindings and startup actions to work.

## Validate

```bash
i3 -C -c ~/.config/i3/config
```

Reload i3 with Mod-R after changing the configuration. `assign` rules apply
when i3 manages a new window, so restart an application to test its placement.

## Key bindings

Press Mod+F1 for the list of keys. It is read from the configuration, where a
`##` line describes the bindings directly below it:

```text
## Close the window
bindsym $mod+Shift+x kill
```

Several bindings may share one line, such as those of the ten workspaces. A
binding without a description is listed as "(no description)".
