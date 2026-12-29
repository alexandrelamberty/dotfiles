# Xresources configuration

This directory contains configuration files for Xresources, which is used to set resource values for X applications, such as terminal emulators and window managers.

## Requirements

This configuration is deployed from the parent dotfiles project with
[GNU Stow](https://www.gnu.org/software/stow/).

## Installation

List `config/xresources` in the profile, or run `stow --dir=config xresources` from the
repository root.

This script will back up any existing `.Xresources` file in your home directory, remove it, and then create a new symbolic link to the configuration files in this directory.

## Structure

The main configuration file is `.Xresources`, which is placed in the user's home directory. This file can be used to customize the appearance and behavior of X applications.

Additional configuration files for specific applications are also included:

- xterm
- urxvt
- xscreensaver

## References

- <https://wiki.archlinux.org/index.php/Xresources>
