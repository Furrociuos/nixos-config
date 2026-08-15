{ pkgs, inputs, ... }:

{
    home.packages = with pkgs; [
      fastfetch
      matugen
      kitty
      awww
      ripgrep
      grimblast
      gnome-disk-utility
      gnirehtet
      brightnessctl
      playerctl
      cliphist
      wl-clipboard
      mission-center
      ns-usbloader
      steam-rom-manager
      simple-scan
      baobab
      evtest
      bitwarden-cli
      jq
      stress-ng
      glmark2
      gcc
      wlr-randr
      inputs.boilr-custom.packages.${pkgs.stdenv.hostPlatform.system}.boilr
    ];
  }
