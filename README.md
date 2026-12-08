# dotfiles

Configuration for macOS with [chezmoi](https://www.chezmoi.io) and for NixOS with a [flake](https://wiki.nixos.org/wiki/Flakes) and [home-manager](https://github.com/nix-community/home-manager).

App configs live in `home/`, in [chezmoi's source layout](https://www.chezmoi.io/reference/source-state-attributes/) (`dot_config/git` is `~/.config/git`). On NixOS, home-manager declares git and gh config natively in `nixos/home.nix`, and links Neovim, rex and Claude configs read-only from `home/`. Changes to the duplicated configs must be made in both places.

## macOS

Packages are [declared](https://www.chezmoi.io/user-guide/advanced/install-packages-declaratively/) in `home/.chezmoidata/packages.toml`. chezmoi installs them with Homebrew and uninstalls any formula, cask or tap not listed.

[Homebrew](https://brew.sh) must be installed and on `PATH`. Then install chezmoi, packages and configs.

```sh
brew install chezmoi
chezmoi init --apply https://github.com/EskelinenAntti/dotfiles.git
```

## NixOS

The system is in `nixos/configuration.nix`, and the user's packages, shell and configs in `nixos/home.nix`. chezmoi is not used.

```sh
git clone https://github.com/EskelinenAntti/dotfiles.git
cd dotfiles
sudo nixos-rebuild switch --flake .#nixos
```

On a new machine, replace `nixos/hardware-configuration.nix` with the output of `nixos-generate-config --show-hardware-config` first.

Update inputs with `nix flake update` and format with `nix fmt`.
