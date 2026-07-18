{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    mangohud
    protonplus
    heroic-unwrapped
    faugus-launcher
    steam-rom-manager
    umu-launcher
    eden
    prismlauncher
    inputs.vk-layer-flimes.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  }
