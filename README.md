# dotfiles

User config for macOS and NixOS. Both use [chezmoi](https://www.chezmoi.io) for configs. App configs live in `home/`, in [chezmoi's source layout](https://www.chezmoi.io/reference/source-state-attributes/) (`dot_config/git` is `~/.config/git`).

Packages are [declared](https://www.chezmoi.io/user-guide/advanced/install-packages-declaratively/) in `home/.chezmoidata/packages.toml`. On macOS chezmoi installs `packages.darwin` with Homebrew. On NixOS the flake installs `packages.nix.stable` from nixpkgs and `packages.nix.unstable` from nixpkgs-unstable. The NixOS system, shell and services are configured in the flake.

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

The rebuild runs `chezmoi apply` from the flake source, so config edits take effect after a rebuild. It overwrites local changes to managed files.

```sh
sudo nixos-rebuild switch --flake github:EskelinenAntti/dotfiles#nixos
```

## Git email

To use another email on a work machine, override it in `~/.config/git/local`:

```sh
git config -f ~/.config/git/local user.email me@work.example
```
