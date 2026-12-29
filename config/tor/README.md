# Tor configuration

This directory contains configuration files for Tor, a free and open-source software for enabling anonymous communication over the internet.

## Requirements

This configuration is deployed from the parent dotfiles project with
[GNU Stow](https://www.gnu.org/software/stow/).

## Installation

List `config/tor` in the profile, or run `stow --dir=config tor` from the
repository root.

This script will back up any existing `torrc` file in your Tor configuration directory (usually located at `/etc/tor/` or `~/.tor/`), remove it, and then create a new symbolic link to the configuration files in this directory.

## Structure

The main configuration file is `torrc`, which is placed in the Tor configuration directory. This file contains various settings for Tor, such as relay configurations, exit policies, and performance tuning options.

## References

- <https://www.torproject.org/docs/tor-manual.html.en>
