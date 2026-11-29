# dotfiles

macOS user config, managed with [mise dotfiles](https://mise.jdx.dev/dotfiles.html) and [mise bootstrap](https://mise.jdx.dev/bootstrap.html).

| Source | Target | Mode |
| --- | --- | --- |
| `fish/` | `~/.config/fish` | symlink each file |
| `gh/` | `~/.config/gh` | symlink each file |
| `git/config.tera` | `~/.config/git/config` | template |
| `claude/` | `~/.claude` | symlink each file |
| `rex/` | `~/.config/rex` | symlink |

Rex itself is installed manually.

`mise bootstrap` also:

- installs the Homebrew formulae and casks in `[bootstrap.packages]` ([docs](https://mise.jdx.dev/bootstrap/packages/brew.html))
- sets fish as the login shell
- clones [neovim-configuration](https://github.com/EskelinenAntti/neovim-configuration) into `~/.config/nvim`

## Bootstrap

Requires an Apple Silicon Mac. The repo is private, so log in with gh first. It creates an SSH key and adds it to GitHub.

```sh
brew install mise gh
gh auth login -p ssh
mise bootstrap --from git@github.com:EskelinenAntti/dotfiles.git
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
