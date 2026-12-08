# dotfiles

[chezmoi](https://www.chezmoi.io) configuration for macOS.

App configs live in `home/`, in [chezmoi's source layout](https://www.chezmoi.io/reference/source-state-attributes/) (`dot_config/git` is `~/.config/git`). The Neovim config is cloned from [neovim-configuration](https://github.com/EskelinenAntti/neovim-configuration) into `~/.config/nvim` as a [git-repo external](https://www.chezmoi.io/reference/special-files/chezmoiexternal-format/), so it can be edited and pushed in place.

Packages are [declared](https://www.chezmoi.io/user-guide/advanced/install-packages-declaratively/) in `home/.chezmoidata/packages.toml`. chezmoi installs them with Homebrew and uninstalls any formula, cask or tap not listed.

## Bootstrap

### Prerequisites

[Homebrew](https://brew.sh) installed. chezmoi manages `~/.zprofile`, which puts it on `PATH` with `brew shellenv`. Then install chezmoi.

```sh
brew install chezmoi
```

### Install

Install packages and copy the configs. The shell is macOS's default zsh.

```sh
chezmoi init --apply https://github.com/EskelinenAntti/dotfiles.git
```
