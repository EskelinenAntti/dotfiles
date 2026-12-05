# dotfiles

User config for macOS and NixOS. macOS uses [chezmoi](https://www.chezmoi.io) for configs and [declares Homebrew packages](https://www.chezmoi.io/user-guide/advanced/install-packages-declaratively/) in `home/.chezmoidata/packages.yaml`. NixOS uses the flake in this repo.

App configs live in `home/`, in [chezmoi's source layout](https://www.chezmoi.io/reference/source-state-attributes/) (`dot_config/fish` is `~/.config/fish`). Both chezmoi and the NixOS flake read them from there.

## Bootstrap

### macOS

#### Prerequisites

[Homebrew](https://brew.sh) installed and on `PATH`. Then install chezmoi.

```sh
brew install chezmoi
```

#### Install

Install packages and copy the configs. The shell is macOS's default zsh.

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
