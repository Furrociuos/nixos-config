{ pkgs, ... }:

{
    home.packages = with pkgs; [
      neovim
      zed-editor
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
  }
