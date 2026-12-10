# dotfiles

[chezmoi](https://www.chezmoi.io) configuration for macOS.

App configs live in `home/`, in [chezmoi's source layout](https://www.chezmoi.io/reference/source-state-attributes/) (`dot_config/git` is `~/.config/git`). The Neovim config is cloned from [neovim-configuration](https://github.com/EskelinenAntti/neovim-configuration) into `~/.config/nvim` as a [git-repo external](https://www.chezmoi.io/reference/special-files/chezmoiexternal-format/), so it can be edited and pushed in place.

Packages are listed in `home/dot_Brewfile.tmpl`, installed as `~/.Brewfile`. When it changes, `chezmoi apply` runs `brew bundle install --global --force-cleanup`, which installs what is listed and uninstalls any formula, cask or tap that is not.

Machine-specific packages that should stay out of this repo go in the local chezmoi config (`chezmoi edit-config`), as [template data](https://www.chezmoi.io/user-guide/manage-machine-to-machine-differences/). They are appended to `~/.Brewfile` and kept on re-running `chezmoi init`. Taps of fully-qualified names are added and kept automatically.

```toml
[data.brew]
formulas = ["acme/tools/cli"]
casks = ["slack"]
```

## Bootstrap

### Prerequisites

[Homebrew](https://brew.sh) installed. chezmoi manages `~/.zprofile`, which puts it on `PATH` with `brew shellenv`. Then install chezmoi.

```sh
brew install chezmoi
```

### Install

Install packages and copy the configs. `chezmoi init` asks for the email address used in the git config, defaulting to the personal one. The shell is macOS's default zsh.

```sh
chezmoi init --apply https://github.com/EskelinenAntti/dotfiles.git
```
