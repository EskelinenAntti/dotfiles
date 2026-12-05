{
  inputs,
  lib,
  pkgs,
  ...
}:

let
  inherit (lib.importTOML ../home/.chezmoidata/packages.toml) packages;
in
{
  imports = [ inputs.rex.homeManagerModules.default ];

  home.packages =
    lib.attrVals packages.nix.stable pkgs ++ lib.attrVals packages.nix.unstable pkgs.unstable;

  home.activation.chezmoi = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run ${lib.getExe pkgs.chezmoi} apply --force --source ${../home}
  '';

  home.sessionVariables.EDITOR = "nvim";

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set -g fish_greeting
      fish_vi_key_bindings
    '';
  };

  programs.fzf = {
    enable = true;
    defaultOptions = [ "--walker-skip .git,node_modules,target,build" ];
  };

  programs.zoxide = {
    enable = true;
    options = [ "--cmd cd" ];
  };

  programs.starship.enable = true;

  services.rex = {
    enable = true;
    tailscale.enable = true;
  };
  programs.rex.sshGuard = false;

  home.stateVersion = "26.05";
}
