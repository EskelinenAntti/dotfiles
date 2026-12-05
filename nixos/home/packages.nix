{ pkgs, ... }:

let
  inherit (builtins.fromTOML (builtins.readFile ../../home/.chezmoidata/packages.toml)) packages;
in
{
  home.packages =
    map (name: pkgs.${name}) packages.nix ++ map (name: pkgs.unstable.${name}) packages.nix-unstable;
}
