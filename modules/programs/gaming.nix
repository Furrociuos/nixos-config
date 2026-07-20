{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    protonplus
    heroic-unwrapped
    faugus-launcher
    eden
    prismlauncher
    inputs.vk-layer-flimes.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  }
