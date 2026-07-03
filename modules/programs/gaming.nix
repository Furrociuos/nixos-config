{ pkgs, ... }:

{
  home.packages = with pkgs; [
    mangohud
    protonplus
    heroic
    lutris
    steam-rom-manager
    gamemode
    libstrangle
    ];
  }
