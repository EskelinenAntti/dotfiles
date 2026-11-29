{ config, pkgs, ... }:

let
  repo = "${config.home.homeDirectory}/code/dotfiles";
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
    "fish/config.fish".source = ../../fish/config.fish;
    "gh/config.yml".source = ../../gh/config.yml;
    "rex".source = ../../rex;
    "nvim".source = config.lib.file.mkOutOfStoreSymlink "${repo}/nvim";
    "git/config".text =
      builtins.replaceStrings [ "{{ vars.git_email }}" ] [ "antti.eskelinen.dev@gmail.com" ]
        (builtins.readFile ../../git/config.tera);
  };

  home.file.".claude/CLAUDE.md".source = ../../claude/CLAUDE.md;

  home.stateVersion = "26.05";
}
