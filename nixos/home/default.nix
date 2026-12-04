{ pkgs, ... }:

let
  link = path: ../../home + "/${path}";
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
    "fish/config.fish".source = link "dot_config/fish/config.fish";
    "gh/config.yml".source = link "dot_config/gh/config.yml";
    "git/config".source = link "dot_config/git/config";
    "rex/init.lua".source = link "dot_config/rex/init.lua";
    "rex/.luarc.json".source = link "dot_config/rex/dot_luarc.json";
    "nvim".source = link "dot_config/nvim";
  };

  home.file.".claude/CLAUDE.md".source = link "dot_claude/CLAUDE.md";

  home.stateVersion = "26.05";
}
