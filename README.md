# dotfiles

[chezmoi](https://www.chezmoi.io) configuration for macOS.

App configs live in `home/`, in [chezmoi's source layout](https://www.chezmoi.io/reference/source-state-attributes/) (`dot_config/git` is `~/.config/git`).

Packages are [declared](https://www.chezmoi.io/user-guide/advanced/install-packages-declaratively/) in `home/.chezmoidata/packages.toml`. chezmoi installs `packages.darwin` with Homebrew and uninstalls any formula, cask or tap not listed.

## Bootstrap

### Prerequisites

[Homebrew](https://brew.sh) installed and on `PATH`. Then install chezmoi.

```sh
brew install chezmoi
```

### Install

Install packages and copy the configs. The shell is macOS's default zsh.

```sh
chezmoi init --apply https://github.com/EskelinenAntti/dotfiles.git
```
