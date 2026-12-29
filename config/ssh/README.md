# Ssh configuration

## Requirements

This configuration is deployed from the parent dotfiles project with
[GNU Stow](https://www.gnu.org/software/stow/).

## Private hosts

`~/.config/secrets/ssh` holds the hosts at home, in the format of `ssh_config`.
SSH ignores the `Include` line if the file does not exist.

## References
