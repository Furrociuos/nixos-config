{ pkgs, ... }:

{
    home.packages = with pkgs; [
# IDEs
      neovim
      jetbrains.idea
      android-studio
      git
      github-cli

# LANGUAGES
      python3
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
