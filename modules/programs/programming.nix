{ pkgs, ... }:

{
    home.packages = with pkgs; [
# IDEs
      neovim
      jetbrains.idea
      zed-editor
      git
      github-cli

# LANGUAGES
      lua-language-server
      nil
      nixd
      nixpkgs-fmt
      stylua
      qt6.qtdeclarative
      jdk25
      jdt-language-server
      ant
    ];
  }
