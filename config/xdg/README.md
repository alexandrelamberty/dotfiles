# XDG Base Directory configuration

This directory contains information about the XDG Base Directory specification, which defines a set of standard base directories for different types of user-specific files, such as configuration files, data files, and cache files.

## Requirements

This configuration is deployed from the parent dotfiles project with
[GNU Stow](https://www.gnu.org/software/stow/).

## Overview

The XDG Base Directory specification helps to organize user files in a consistent manner across different applications. It defines several environment variables that specify the locations of these directories.

For example:

- $XDG_CONFIG_HOME: Location for user-specific configuration files (defaults to ~/.config).
- $XDG_DATA_HOME: Location for user-specific data files (defaults to ~/.local/share).
- $XDG_CACHE_HOME: Location for user-specific cache files (defaults to ~/.cache).

## Installation

List `config/xdg` in the profile, or run `stow --dir=config xdg` from the
repository root.

This script will back up any existing `~/.config/xdg` directory, remove it, and then create a new symbolic link to the configuration files in this directory.

## Structure

The main configuration files are organized within the `xdg` directory, which is placed in the `~/.config/` directory. Each subdirectory corresponds to a specific application or purpose, following the XDG Base Directory specification.  

## References

- <https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html>
