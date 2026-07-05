{ pkgs, ... }:

{
    home.packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      fira-sans
      material-symbols
    ];
  }
