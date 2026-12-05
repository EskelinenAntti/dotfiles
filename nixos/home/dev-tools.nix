{ inputs, ... }:

{
  imports = [ inputs.rex.homeManagerModules.default ];

  services.rex = {
    enable = true;
    tailscale.enable = true;
  };
  programs.rex.sshGuard = false;
}
