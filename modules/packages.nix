{ config, pkgs, inputs, ... }:

{

home.packages = with pkgs; [
  git
  neovim
  rofi
  mpv
  quickshell
  matugen
  fastfetch
  bluetui
  wiremix
  yazi
  (config.lib.nixGL.wrap kitty)
];


targets.genericLinux.nixGL.packages = inputs.nixgl.packages;

  }
