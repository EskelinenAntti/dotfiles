fish_add_path /opt/homebrew/bin /opt/homebrew/sbin

set -gx EDITOR nvim
set -gx FZF_DEFAULT_OPTS "--walker-skip .git,node_modules,target,build"

if status is-interactive
    fzf --fish | source
    zoxide init fish --cmd cd | source
    starship init fish | source

    set -g fish_greeting
    fish_vi_key_bindings
end
