# dotfiles

User config for NixOS and macOS, managed with [mise dotfiles](https://mise.jdx.dev/dotfiles.html) and [mise bootstrap](https://mise.jdx.dev/bootstrap.html).

| Source | Target | Mode |
| --- | --- | --- |
| `fish/config.fish` | `~/.config/fish/config.fish` | symlink |
| `gh/config.yml` | `~/.config/gh/config.yml` | symlink |
| `mise/config.toml` | `~/.config/mise/config.toml` | symlink |
| `git/config.tera` | `~/.config/git/config` | template |

`mise bootstrap` also clones [neovim-configuration](https://github.com/EskelinenAntti/neovim-configuration) into `~/.config/nvim`. On macOS it sets fish as the login shell, adding it to `/etc/shells` with sudo if needed. On NixOS the login shell comes from `/etc/nixos`.

## Bootstrap on macOS

```sh
brew install mise fish
mise bootstrap --from https://github.com/EskelinenAntti/dotfiles.git
mise install
```

## Bootstrap on NixOS

mise, fish and nix-ld come from `/etc/nixos`.

```sh
gh repo clone EskelinenAntti/dotfiles ~/code/dotfiles
cd ~/code/dotfiles
mise trust
mise bootstrap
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
