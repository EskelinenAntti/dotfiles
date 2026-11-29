# dotfiles

User config for macOS and NixOS. macOS uses [mise dotfiles](https://mise.jdx.dev/dotfiles.html) and [mise bootstrap](https://mise.jdx.dev/bootstrap.html). NixOS uses the flake in this repo.

## Bootstrap

Requires an Apple Silicon Mac. Log in with gh first so it creates an SSH key and adds it to GitHub.

```sh
brew install mise gh
gh auth login -p ssh
mise bootstrap --from git@github.com:EskelinenAntti/dotfiles.git
```

Add `--env ai` to also install the AI tools in `mise.ai.toml`.

```sh
mise --env ai bootstrap --from git@github.com:EskelinenAntti/dotfiles.git
```

## Git email

To use another email on a work machine:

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

```sh
sudo nixos-rebuild switch --flake .#nixos
```
