{ lib, pkgs, ... }:

let
  data = builtins.fromTOML (builtins.readFile ../../home/.chezmoidata/packages.toml);
in
{
  home.packages = map (
    name: lib.getAttrFromPath (lib.splitString "." name) pkgs
  ) data.packages.linux.nix;
}
