set -gx EDITOR nvim
set -gx FZF_DEFAULT_OPTS "--walker-skip .git,node_modules,target,build"

if status is-interactive
    set -g fish_greeting
    fish_vi_key_bindings
    fzf --fish | source
    zoxide init fish --cmd cd | source
    starship init fish | source
end
