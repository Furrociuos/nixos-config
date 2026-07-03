{ config, pkgs, inputs, ... }:

{

home.packages = with pkgs; [
  git
  github-cli
  neovim
  rofi
  mpv
  quickshell
  matugen
  fastfetch
  bluetui
  wiremix
  yazi
  kitty
  material-symbols
  fira-sans
  vesktop
  awww
  nerd-fonts.jetbrains-mono
  gcc
  nodejs
  cliphist
  nil
  nixpkgs-fmt
  lua-language-server
  stylua
  ripgrep
  clipse
  grimblast
  kdePackages.dolphin
  kdePackages.qt6ct
  udiskie
  btop
  brightnessctl
  inputs.hyprland-preview-share-picker.packages.${pkgs.stdenv.hostPlatform.system}.default
  inputs.wlctl.packages.${pkgs.system}.default
  inputs.boilr-custom.packages.${pkgs.system}.boilr
];

}
