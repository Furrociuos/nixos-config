{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    protonplus
    eden
    prismlauncher
    inputs.vk-layer-flimes.packages.${pkgs.stdenv.hostPlatform.system}.default
    goverlay
    ];
  }
