# Git

## Parent project

This directory is a direct GNU Stow package in the parent
[dotfiles project](../../README.md). It links `.config/git/config` to
`~/.config/git/config`.

## Requirements

- [GNU Stow](https://www.gnu.org/software/stow/) deploys this package.
- Git is required to use the installed configuration.

## Install

Add `config/git` to `profiles/profile` and run `install.sh`, or link only this
package from the repository root:

```bash
stow --dir=config git
```

## Content

The package sets the author name, keeps `master` as the default initial
branch, uses `vimdiff` for merge/diff resolution, and disables confirmation for
interactive difftool sessions.

The email is private and comes from `~/.config/secrets/git`:

```ini
[user]
	email = you@example.org
```

Without it, Git refuses to commit instead of guessing an address.

## Reference

- <https://git-scm.com/docs/git-config>
- <https://git-scm.com/docs/git-config#FILES>
