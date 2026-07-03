{ config, pkgs, inputs, ... }:


{
  home.username = "furrociuos";
  home.homeDirectory = "/home/furrociuos";

  home.stateVersion = "26.05"; # Please read the comment before changing.

  home.sessionVariables = {
    EDITOR = "nvim";
    QT_QPA_PLATFORMTHEME = "gtk";
    QT_WAYLAND_DISABLE_WINDOWDECORATION = 1;
  };

  programs.home-manager.enable = true;

  imports = [
    ./modules/programs
    ./modules/configs.nix
    ./modules/packages.nix
    ./modules/services.nix
    ./modules/dconf.nix
    ./modules/others.nix
  ];

}
