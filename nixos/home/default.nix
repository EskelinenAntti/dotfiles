{ config, pkgs, ... }:

let
  link =
    path: config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/code/dotfiles/config/${path}";
in
{
  imports = [
    ./neovim.nix
    ./dev-tools.nix
  ];

  home.packages = with pkgs; [
    fzf
    gh
    git
    lazygit
    starship
    zoxide
  ];

  xdg.configFile = {
    "fish/config.fish".source = link "fish/config.fish";
    "gh/config.yml".source = link "gh/config.yml";
    "git/config".source = link "git/config";
    "rex".source = link "rex";
    "nvim".source = link "nvim";
  };

  home.file.".claude/CLAUDE.md".source = link "claude/CLAUDE.md";

  home.stateVersion = "26.05";
}
