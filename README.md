# dotfiles

Personal configuration files and environment settings.


## Requirements

- [Git](https://git-scm.com/)
- [GNU Stow](https://www.gnu.org/software/stow/)

## Structure

Each top-level directory is a Stow package mirroring `$HOME`.

## Setup

1. Clone the repository

```sh
git clone https://github.com/some-user-name/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

2. Prepare target directories

Pre-create ~/.config so Stow links individual app folders (~/.config/nvim) instead of folding the entire directory:

```sh
mkdir -p ~/.config
```

3. Preview and stow packages

Run a dry run (`-n`) first:

```sh
stow -n -v -t ~ */
```

If everything looks clean, apply the symlinks:

```sh
stow -v -t ~ */
```

Or stow only specific packages:

```sh
stow -v -t ~ nvim zsh ...
```

## Updating & Unstowing

```sh
cd ~/dotfiles

# Restow after adding or moving files inside a package
stow -R -v -t ~ <package>

# Remove symlinks for a package
stow -D -v -t ~ <package>
```
