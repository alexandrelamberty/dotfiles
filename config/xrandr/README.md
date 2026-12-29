# Xrandr configuration

This directory contains configuration files for Xrandr, which is used to set display settings such as resolution, orientation, and multi-monitor setups.

## Requirements

This configuration is deployed from the parent dotfiles project with
[GNU Stow](https://www.gnu.org/software/stow/).

## Installation

List `config/xrandr` in the profile, or run `stow --dir=config xrandr` from the
repository root.

This script will back up any existing `~/.config/xrandr/config` file, remove it, and then create a new symbolic link to the configuration files in this directory.

## Structure

The main configuration file is `config`, which is placed in the `~/.config/xrandr/` directory. This file contains the commands to set up your display settings.

## Usage

Create a local configuration by editing the `~/.config/xrandr/config` file.

Sample configuration for a laptop monitor

```bash
#!/bin/sh
xrandr --output eDP1 --mode 1280x800
```

Sample configuration for 3 monitors

```bash
#!/bin/sh
xrandr --output VGA1 --mode 1366x768 --pos 0x0 --rotate right \
--output DVI-D-1-1 --primary --mode 1920x1080 --pos 768x143 --rotate normal \
--output DVI-I-1-1 --mode 1440x900 --pos 2688x233 --rotate normal \
```

## References

- <https://wiki.archlinux.org/title/xrandr>
