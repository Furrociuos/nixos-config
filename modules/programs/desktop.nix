{ pkgs, inputs, ... }:

{
    home.packages = with pkgs; [
      walker
      quickshell
      noctalia
      inputs.hyprland-preview-share-picker.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  }
