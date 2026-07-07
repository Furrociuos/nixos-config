{ pkgs, inputs, ... }:

{
    home.packages = with pkgs; [
      rofi
      quickshell
      hyprlock
      inputs.hyprland-preview-share-picker.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  }
