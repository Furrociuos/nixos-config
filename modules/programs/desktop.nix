{ pkgs, inputs, ... }:

{
    home.packages = with pkgs; [
      vicinae
      quickshell
      hyprlock
      swaynotificationcenter
      inputs.hyprland-preview-share-picker.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  }
