# Xinit configuration

This directory contains configuration files for Xinit, which is used to start the X Window System and manage its initial settings.

## Requirements

This configuration is deployed from the parent dotfiles project with
[GNU Stow](https://www.gnu.org/software/stow/).

## Installation

List `config/xinit` in the profile, or run `stow --dir=config xinit` from the
repository root.

This script will back up any existing `~/.xinitrc` file in your home directory, remove it, and then create a new symbolic link to the configuration files in this directory.

## Structure

The main configuration file is `.xinitrc`, which is placed in the user's home directory. This file contains the commands to start the X Window System and launch applications.

## References

- <https://wiki.archlinux.org/title/Xinit>
