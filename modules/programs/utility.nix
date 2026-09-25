{ pkgs, inputs, ... }:

{
    home.packages = with pkgs; [
      kdePackages.dolphin 
      kdePackages.ark
      udiskie
      pavucontrol
      mpv
      aria2
      tree
      imagemagick
      img2pdf
      tesseract
      zbar
      fastfetch
      matugen
      kitty
      gnome-disk-utility
      gnirehtet
      brightnessctl
      playerctl
      wl-clipboard
      mission-center
      ns-usbloader
      simple-scan
      baobab
      evtest
      bitwarden-cli
      jq
      gcc
      yt-dlp
      wlr-randr
      wl-mirror
    ];
  }
