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

  services.tailscale.enable = true;

  services.rex.loginServer = {
    enable = true;
    accounts.antti.principals = [ "tailscale:antti.eskelinen.dev@gmail.com" ];
    tailscaleServe.enable = true;
  };

  systemd.services.rex-tailscale-serve.serviceConfig.TimeoutStartSec = "10s";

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
