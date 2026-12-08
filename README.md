# dotfiles

[chezmoi](https://www.chezmoi.io) configuration for macOS. NixOS is also supported, but for now it also creates the home configs via `chezmoi` to avoid duplicating everything.

App configs live in `home/`, in [chezmoi's source layout](https://www.chezmoi.io/reference/source-state-attributes/) (`dot_config/git` is `~/.config/git`).

Packages are [declared](https://www.chezmoi.io/user-guide/advanced/install-packages-declaratively/) in `home/.chezmoidata/packages.toml`. On macOS chezmoi installs `packages.darwin` with Homebrew and uninstalls any formula, cask or tap not listed. On NixOS the flake installs `packages.nix.stable` from nixpkgs and `packages.nix.unstable` from nixpkgs-unstable. The NixOS system and services are configured in the flake.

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

The rebuild installs the system and packages, and links `~/.local/share/chezmoi` to `~/code/dotfiles`. Configs are applied with chezmoi, same as on macOS.

```sh
git clone https://github.com/EskelinenAntti/dotfiles.git ~/code/dotfiles
sudo nixos-rebuild switch --flake ~/code/dotfiles#nixos
chezmoi apply
```
