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
      inputs.boilr-custom.packages.${pkgs.stdenv.hostPlatform.system}.boilr
    ];
  }
