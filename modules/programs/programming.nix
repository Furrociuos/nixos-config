{ pkgs, ... }:

{
    home.packages = with pkgs; [
# IDEs
      neovim
      jetbrains.idea
      git
      github-cli

# LANGUAGES
      lua-language-server
      vscode-css-languageserver
      nil
      nixd
      nixpkgs-fmt
      stylua
      qt6.qtdeclarative
      jdk25
      gradle
      jdt-language-server
      ant
    ];
  }
