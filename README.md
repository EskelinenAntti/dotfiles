# dotfiles

User config for macOS and NixOS. macOS uses [chezmoi](https://www.chezmoi.io) for configs and a [Brewfile](https://docs.brew.sh/Brew-Bundle-and-Brewfile) for packages. NixOS uses the flake in this repo.

App configs live in `home/`, in [chezmoi's source layout](https://www.chezmoi.io/reference/source-state-attributes/) (`dot_config/fish` is `~/.config/fish`). Both chezmoi and the NixOS flake read them from there.

## Bootstrap

### macOS

#### Prerequisites

Install [Homebrew](https://brew.sh), then chezmoi.

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"
brew install chezmoi
```

#### Install

This copies the configs, runs `brew bundle` and sets fish as the login shell.

```sh
chezmoi init --apply https://github.com/EskelinenAntti/dotfiles.git
```

### NixOS

App configs are copied into the Nix store, so edits take effect after a rebuild.

```sh
sudo nixos-rebuild switch --flake github:EskelinenAntti/dotfiles#nixos
```

## Git email

To use another email on a work machine, override it in `~/.config/git/local`:

```sh
git config -f ~/.config/git/local user.email me@work.example
```
