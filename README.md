# dotfiles

User config for macOS and NixOS. macOS uses [mise dotfiles](https://mise.jdx.dev/dotfiles.html) and [mise bootstrap](https://mise.jdx.dev/bootstrap.html). NixOS uses the flake in this repo.

| Source | Target | Mode |
| --- | --- | --- |
| `fish/` | `~/.config/fish` | symlink each file |
| `gh/` | `~/.config/gh` | symlink each file |
| `git/config.tera` | `~/.config/git/config` | template |
| `claude/` | `~/.claude` | symlink each file |
| `rex/` | `~/.config/rex` | symlink |
| `nvim/` | `~/.config/nvim` | symlink |

Rex itself is installed manually.

`mise bootstrap` also:

- installs the Homebrew formulae and casks in `[bootstrap.packages]` ([docs](https://mise.jdx.dev/bootstrap/packages/brew.html))
- sets fish as the login shell

## Bootstrap

Requires an Apple Silicon Mac. The repo is private, so log in with gh first. It creates an SSH key and adds it to GitHub.

```sh
brew install mise gh
gh auth login -p ssh
mise bootstrap --from git@github.com:EskelinenAntti/dotfiles.git
```

To also install the AI tools in `mise.ai.toml`, add `--env ai` ([docs](https://mise.jdx.dev/configuration/environments.html)). Pass it to the update commands too.

```sh
mise --env ai bootstrap --from git@github.com:EskelinenAntti/dotfiles.git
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
mise bootstrap --upgrade
```

## NixOS

The flake builds the whole system: `hosts/nixos/` for the machine and `home/` for home-manager, which installs the packages and links the same configs. `nvim/` is a live symlink to this checkout, so the repo must be at `~/code/dotfiles`. Other configs are copied into the Nix store and update on rebuild.

```sh
sudo nixos-rebuild switch --flake ~/code/dotfiles#nixos
```
