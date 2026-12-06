set -gx EDITOR nvim

if status is-interactive
    set -g fish_greeting
    fish_vi_key_bindings
    zoxide init fish --cmd cd | source
    starship init fish | source
end
