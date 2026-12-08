{ pkgs, ... }:

{
  home.packages =
    (with pkgs; [
      neovim
      git
      gh
      lazygit
      nodejs
      go
      cargo
      rustc
      gcc
      ripgrep
      fd
      shellcheck
      stylua
      lua-language-server
      gopls
      ruby-lsp
      bash-language-server
      prettier
      pyright
      typescript-language-server
      vscode-langservers-extracted
      yaml-language-server
      tailwindcss-language-server
      metals
      clang-tools
    ])
    ++ (with pkgs.unstable; [
      claude-code
      codex
    ]);

  home.sessionVariables.EDITOR = "nvim";

  home.file.".claude/CLAUDE.md".source = ../home/dot_claude/CLAUDE.md;

  xdg.configFile = {
    "nvim".source = ../home/dot_config/nvim;
    "rex".source = ../home/dot_config/rex;
    "gh/config.yml".source = ../home/dot_config/gh/config.yml;
    "git/config".source = ../home/dot_config/git/config;
  };

  programs.zsh = {
    enable = true;
    autocd = true;
    defaultKeymap = "viins";
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    history = {
      size = 50000;
      save = 50000;
      share = true;
      ignoreAllDups = true;
      ignoreSpace = true;
    };
    setOptions = [ "INTERACTIVE_COMMENTS" ];
    initContent = ''
      zstyle ':completion:*' menu select
      zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
      KEYTIMEOUT=1
    '';
  };

  programs.zoxide = {
    enable = true;
    options = [
      "--cmd"
      "cd"
    ];
  };

  programs.starship.enable = true;

  home.stateVersion = "26.05";
}
