# Xprofile Configuration

This directory contains configuration files for Xprofile, which is used to set environment variables and run scripts when the X Window System starts.

## Requirements

This configuration is deployed from the parent dotfiles project with
[GNU Stow](https://www.gnu.org/software/stow/).

## Installation

List `config/xprofile` in the profile, or run `stow --dir=config xprofile` from the
repository root.

This script will back up any existing `.xprofile` file in your home directory, remove it, and then create a new symbolic link to the configuration files in this directory.

## Structure

The main configuration file is `.xprofile`, which is placed in the user's home directory. This file can be used to set environment variables, start applications, and configure settings that should be applied when the X session starts.

## References

- <https://wiki.archlinux.org/index.php/Xprofile>
