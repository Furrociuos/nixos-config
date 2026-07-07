{ pkgs, inputs, ... }:

{
    home.packages = with pkgs; [
      fastfetch
      matugen
      kitty
      awww
      ripgrep
      grimblast
      nautilus
      nautilus-python
      nautilus-open-any-terminal
      file-roller
      gnome-disk-utility
      gnirehtet
      brightnessctl
      playerctl
      cliphist
      wl-clipboard
      inputs.boilr-custom.packages.${pkgs.stdenv.hostPlatform.system}.boilr
    ];
  }
