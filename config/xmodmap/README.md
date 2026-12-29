# Xmodmap configuration

This directory contains configuration files for Xmodmap, which is used to customize keyboard mappings in the X Window System.

## Requirements

This configuration is deployed from the parent dotfiles project with
[GNU Stow](https://www.gnu.org/software/stow/).

## Installation

List `config/xmodmap` in the profile, or run `stow --dir=config xmodmap` from the
repository root.

This script will back up any existing `~/.Xmodmap` file in your home directory, remove it, and then create a new symbolic link to the configuration files in this directory.

## Structure

The main configuration file is `.Xmodmap`, which is placed in the user's home directory. This file contains the key remappings and customizations.

## References

- <https://wiki.archlinux.org/title/Xmodmap>
