# dotfiles

macOS user config, managed with [mise dotfiles](https://mise.jdx.dev/dotfiles.html) and [mise bootstrap](https://mise.jdx.dev/bootstrap.html).

| Source | Target | Mode |
| --- | --- | --- |
| `fish/config.fish` | `~/.config/fish/config.fish` | symlink |
| `gh/config.yml` | `~/.config/gh/config.yml` | symlink |
| `mise/config.toml` | `~/.config/mise/config.toml` | symlink |
| `git/config.tera` | `~/.config/git/config` | template |

`mise bootstrap` also installs fish with Homebrew, sets it as the login shell, and clones [neovim-configuration](https://github.com/EskelinenAntti/neovim-configuration) into `~/.config/nvim`.

## Bootstrap

The repo is private, so authenticate git with gh first.

```sh
brew install mise gh
gh auth login
mise bootstrap --from https://github.com/EskelinenAntti/dotfiles.git
mise install
```

## Git email

`git_email` defaults to the personal address. To use another one on a work machine:

```sh
mise vars git_email=me@work.example
mise dot apply
```

## Update

```sh
mise bootstrap --update
mise dot apply
mise upgrade
```
