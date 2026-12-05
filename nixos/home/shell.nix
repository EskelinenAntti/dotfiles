{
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
}
