{ pkgs, ... }:

{
    home.packages = with pkgs; [
      neovim
      jetbrains.idea
      nil
      nixd
      nixpkgs-fmt
      git
      github-cli
      lua-language-server
      stylua
      gcc
      nodejs
    ];

      programs.zed-editor = {
          enable = true;
        };
  }
