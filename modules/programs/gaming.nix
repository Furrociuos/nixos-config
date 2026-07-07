{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    mangohud
    protonplus
    heroic
    steam-rom-manager
    gamemode
    umu-launcher
    eden
    prismlauncher
    inputs.vk-layer-flimes.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    programs.lutris = {
        enable = true;
        extraPackages = with pkgs; [
          vulkan-tools
        ];
      };
  }
