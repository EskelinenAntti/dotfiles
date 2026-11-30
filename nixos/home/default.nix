{ config, pkgs, ... }:

let
  repo = "${config.home.homeDirectory}/code/dotfiles";
in
{
  imports = [
    ./neovim.nix
    ./dev-tools.nix
    ./git.nix
  ];

  home.packages = with pkgs; [
    fzf
    gh
    lazygit
    starship
    zoxide
  ];

  xdg.configFile = {
    "fish/config.fish".source = ../../fish/config.fish;
    "gh/config.yml".source = ../../gh/config.yml;
    "rex".source = ../../rex;
    "nvim".source = config.lib.file.mkOutOfStoreSymlink "${repo}/nvim";
  };

  home.file.".claude/CLAUDE.md".source = ../../claude/CLAUDE.md;

  home.stateVersion = "26.05";
}
