# dotfiles

User config for macOS and NixOS. Both use [chezmoi](https://www.chezmoi.io) for configs. App configs live in `home/`, in [chezmoi's source layout](https://www.chezmoi.io/reference/source-state-attributes/) (`dot_config/git` is `~/.config/git`).

Packages are [declared](https://www.chezmoi.io/user-guide/advanced/install-packages-declaratively/) in `home/.chezmoidata/packages.toml`. On macOS chezmoi installs `packages.darwin` with Homebrew. On NixOS the flake reads `packages.linux.nix` into `home.packages` (`unstable.foo` picks from nixpkgs-unstable). The NixOS system, shell and services are configured in the flake.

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

Install packages, then copy the configs.

```sh
sudo nixos-rebuild switch --flake github:EskelinenAntti/dotfiles#nixos
chezmoi init --apply https://github.com/EskelinenAntti/dotfiles.git
```

## Git email

To use another email on a work machine, override it in `~/.config/git/local`:

```sh
git config -f ~/.config/git/local user.email me@work.example
```
