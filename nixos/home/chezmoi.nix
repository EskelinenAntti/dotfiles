{
  inputs,
  lib,
  pkgs,
  ...
}:

{
  home.activation.chezmoi = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run ${lib.getExe pkgs.chezmoi} apply --force --no-tty --source ${inputs.self}
  '';
}
