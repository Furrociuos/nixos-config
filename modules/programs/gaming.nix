{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    protonplus
    eden
    vulkan-tools
    mangohud
    heroic
    faugus-launcher
    prismlauncher
    lutris
    antimicrox
    inputs.omakade.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  }
