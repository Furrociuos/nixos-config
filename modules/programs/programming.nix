{ pkgs, ... }:

{
    home.packages = with pkgs; [
      neovim
      nil
      nixd
      nixpkgs-fmt
      git
      github-cli
      lua-language-server
      stylua
      gcc
      nodejs
      qt6.qtdeclarative
    ];

      programs.zed-editor = {
          enable = true;
        };
  }
