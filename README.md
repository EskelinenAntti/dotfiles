# dotfiles

User config for macOS and NixOS. macOS uses [mise dotfiles](https://mise.jdx.dev/dotfiles.html) and [mise bootstrap](https://mise.jdx.dev/bootstrap.html). NixOS uses the flake in this repo.

App configs live in `config/`, one folder per app. `mise.toml` is the macOS entry point and `flake.nix` the NixOS one.

## Bootstrap

Requires an Apple Silicon Mac. Log in with gh first so it creates an SSH key and adds it to GitHub.

```sh
brew install mise gh
gh auth login -p ssh
mise bootstrap --from git@github.com:EskelinenAntti/dotfiles.git
```

## Git email

To use another email on a work machine, override it in `~/.config/git/local`:

```sh
git config -f ~/.config/git/local user.email me@work.example
```

## Update

```sh
mise bootstrap --update
mise bootstrap --upgrade
```

## NixOS

No clone needed. App configs are copied into the Nix store, so edits take effect after a rebuild.

```sh
sudo nixos-rebuild switch --flake github:EskelinenAntti/dotfiles#nixos
```

From a local checkout, use `--flake .#nixos` instead.
