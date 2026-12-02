# dotfiles

User config for macOS and NixOS. macOS uses [mise dotfiles](https://mise.jdx.dev/dotfiles.html) and [mise bootstrap](https://mise.jdx.dev/bootstrap.html). NixOS uses the flake in this repo.

App configs live in `config/`, one folder per app. `mise.toml` is the macOS entry point and `flake.nix` the NixOS one.

## Bootstrap

### macOS

Requires an Apple Silicon Mac. Log in with gh first so it creates an SSH key and adds it to GitHub.

```sh
brew install mise gh
gh auth login -p ssh
mise bootstrap --from git@github.com:EskelinenAntti/dotfiles.git
```

### NixOS

No clone needed. App configs are copied into the Nix store, so edits take effect after a rebuild.

```sh
sudo nixos-rebuild switch --flake github:EskelinenAntti/dotfiles#nixos
```

From a local checkout, use `--flake .#nixos` instead.

## Update

Pull the latest dotfiles and apply them.

```sh
# macOS
mise bootstrap --update

# NixOS
sudo nixos-rebuild switch --refresh --flake github:EskelinenAntti/dotfiles#nixos
```

## Upgrade

Upgrade packages and tools.

```sh
# macOS
mise bootstrap --upgrade
```

On NixOS, bump `flake.lock` in a local checkout, push it, then run the update command.

```sh
nix flake update
git commit -am "update flake inputs" && git push
```

## Git email

To use another email on a work machine, override it in `~/.config/git/local`:

```sh
git config -f ~/.config/git/local user.email me@work.example
```
