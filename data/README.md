# Shared XDG data

## Parent project

This directory is tracked directly in the parent [dotfiles project](../README.md).
It contains XDG data consumed by desktop applications and configuration
packages.

## Requirements

- [GNU Stow](https://www.gnu.org/software/stow/) is required to install any
  data package below this directory.
- Optional cache-refresh tools depend on the desktop-data package being
  installed, such as `desktop-file-utils` or GTK.

## Install

Each folder is a Stow package. List `data/<type>` in the profile, or run
`stow --dir=data icons` from the repository root.

Web pages and system commands are not desktop entries. They are listed
in `links` and `system` in `config/rofi/.config/rofi`.

## Structure

- `applications/` supplies XDG desktop entries.
- `backgrounds/` supplies wallpaper assets.
- `icons/` supplies icon themes and application icons.
- `mime/` supplies MIME associations.
- `sounds/` supplies notification sounds.

Every package preserves its intended XDG path below `.local/share`.

## Integrations

Rofi uses desktop entries and icons; Dunst can use sounds and icons. Install
only the data packages needed by the corresponding configuration.

## Validate

After installing desktop entries or icons, refresh the relevant user caches
when available:

```bash
update-desktop-database ~/.local/share/applications
gtk-update-icon-cache ~/.local/share/icons/<theme>
```

Both commands are optional and depend on the installed desktop tooling.
