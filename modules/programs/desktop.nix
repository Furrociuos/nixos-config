{ pkgs, inputs, ... }:

{
    home.packages = with pkgs; [
      vicinae
      inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
      quickshell
      hyprlock
      inputs.hyprland-preview-share-picker.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  }
