{ config, pkgs, inputs, ... }:


{
  home.username = "furrociuos";
  home.homeDirectory = "/home/furrociuos";

  home.stateVersion = "26.05"; # Please read the comment before changing.


  programs.home-manager.enable = true;

  imports = [
    ./modules/programs
    ./modules/services.nix
    ./modules/dconf.nix
    ./modules/packages.nix
    ./modules/configs.nix
    ./modules/others.nix
    ./modules/gtk.nix
    ./modules/qt.nix
    ./modules/hyprland-plugins.nix
  ];

}
