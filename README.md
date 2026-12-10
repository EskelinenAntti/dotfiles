# dotfiles

[chezmoi](https://www.chezmoi.io) configuration for macOS.

App configs live in `home/`, in [chezmoi's source layout](https://www.chezmoi.io/reference/source-state-attributes/) (`dot_config/git` is `~/.config/git`). The Neovim config is cloned from [neovim-configuration](https://github.com/EskelinenAntti/neovim-configuration) into `~/.config/nvim` as a [git-repo external](https://www.chezmoi.io/reference/special-files/chezmoiexternal-format/), so it can be edited and pushed in place.

Packages are listed in `home/dot_Brewfile.tmpl`, installed as `~/.Brewfile`. When it changes, `chezmoi apply` runs `brew bundle install --global --force-cleanup`, which installs what is listed and uninstalls any formula, cask or tap that is not.

Machine-specific packages go in the local chezmoi config (`chezmoi edit-config`), as [template data](https://www.chezmoi.io/user-guide/manage-machine-to-machine-differences/). List them under `[data]` as `formulas` and `casks` arrays. They are appended to `~/.Brewfile` and kept on re-running `chezmoi init`.

```toml
[data]
formulas = ["anomalyco/tap/opencode"]
casks = ["claude"]
```

Packages from third-party taps are written with their full name (`user/tap/name`). Their tap is added automatically, and only that one formula or cask is [trusted](https://github.com/Homebrew/brew/blob/main/docs/Tap-Trust.md), not the whole tap. Bare names stay untrusted, so they only install from official Homebrew taps. Trusting a formula does not trust its dependencies, so when one depends on other formulae from a tap, list that tap in a `taps` array (`taps = ["user/tap"]`) to trust all of it. Cleanup resets Homebrew's trust store to what the Brewfile declares, so trust given by hand with `brew trust` does not last.

The shared git config is installed as `~/.config/git/config`. Git also reads `~/.gitconfig`, which chezmoi creates empty once and does not manage, and its settings win. Machine-specific settings, and anything tools write with `git config --global`, go there.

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
