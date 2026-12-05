{
  imports = [
    ./packages.nix
    ./chezmoi.nix
    ./neovim.nix
    ./dev-tools.nix
    ./shell.nix
  ];

  home.stateVersion = "26.05";
}
