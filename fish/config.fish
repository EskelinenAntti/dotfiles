/opt/homebrew/bin/brew shellenv fish | source

set -gx EDITOR nvim
set -gx FZF_DEFAULT_OPTS "--walker-skip .git,node_modules,target,build"

if status is-interactive
    mise activate fish | source
    fzf --fish | source
    zoxide init fish | source
    starship init fish | source

    set -g fish_greeting
    fish_vi_key_bindings
end
