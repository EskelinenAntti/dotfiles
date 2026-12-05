{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    sideloadInitLua = true;
    defaultEditor = true;
    extraPackages = with pkgs; [
      bash-language-server
      clang-tools
      fd
      go
      gopls
      lua-language-server
      metals
      prettier
      pyright
      ripgrep
      ruby-lsp
      shellcheck
      stylua
      tailwindcss-language-server
      typescript-language-server
      vscode-langservers-extracted
      yaml-language-server
    ];
  };

}
