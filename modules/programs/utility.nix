{ pkgs, inputs, ... }:

{
    home.packages = with pkgs; [
      fastfetch
      matugen
      kitty
      awww
      ripgrep
      grimblast
      kdePackages.dolphin
      kdePackages.ark
      gnome-disk-utility
      gnirehtet
      brightnessctl
      inputs.boilr-custom.packages.${pkgs.stdenv.hostPlatform.system}.boilr
    ];
  }
