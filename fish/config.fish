fish_add_path /opt/homebrew/bin /opt/homebrew/sbin
fish_add_path --append /opt/homebrew/opt/llvm/bin

set -gx EDITOR nvim
set -gx FZF_DEFAULT_OPTS "--walker-skip .git,node_modules,target,build"

if status is-interactive
    fzf --fish | source
    zoxide init fish | source
    starship init fish | source

    set -g fish_greeting
    fish_vi_key_bindings
end
