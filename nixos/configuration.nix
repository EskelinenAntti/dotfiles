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
  imports = [
    ./hardware-configuration.nix
    inputs.rex.nixosModules.default
  ];

  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  networking = {
    hostName = "nixos";
    networkmanager.enable = true;
  };

  time.timeZone = "Europe/Helsinki";

  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = lib.genAttrs [
      "LC_ADDRESS"
      "LC_IDENTIFICATION"
      "LC_MEASUREMENT"
      "LC_MONETARY"
      "LC_NAME"
      "LC_NUMERIC"
      "LC_PAPER"
      "LC_TELEPHONE"
      "LC_TIME"
    ] (_: "fi_FI.UTF-8");
  };

  systemd.sleep.settings.Sleep = {
    AllowSuspend = "no";
    AllowHibernation = "no";
  };

  programs.fish.enable = true;

  users.users.antti = {
    isNormalUser = true;
    description = "Antti Eskelinen";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    shell = pkgs.fish;
    packages =
      lib.attrVals packages.nix.stable pkgs ++ lib.attrVals packages.nix.unstable pkgs.unstable;
  };

  system.activationScripts.chezmoi = {
    deps = [ "users" ];
    text = "runuser -u antti -- ${lib.getExe pkgs.chezmoi} apply --force --source ${../home}";
  };

  systemd.tmpfiles.settings.chezmoi."/home/antti/.local/share/chezmoi"."L+".argument =
    "/home/antti/code/dotfiles";

  services.rex = {
    enable = true;
    user = "antti";
    group = "users";
    tailscale = {
      enable = true;
      hostname = "nixos";
    };
  };

  environment.sessionVariables.REX_SERVER = "unix:///run/rex/server.sock";

  nixpkgs = {
    config.allowUnfree = true;
    overlays = [
      (final: _prev: {
        unstable = import inputs.nixpkgs-unstable {
          inherit (final) config;
          inherit (final.stdenv.hostPlatform) system;
        };
      })
    ];
  };

  nix = {
    settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 30d";
    };
    optimise.automatic = true;
  };

  # Keep this at the version used for the initial installation.
  system.stateVersion = "26.05";
}
