{ config, pkgs, inputs, ... }:


{
  home.username = "furrociuos";
  home.homeDirectory = "/home/furrociuos";

  home.stateVersion = "26.05"; # Please read the comment before changing.


  programs.home-manager.enable = true;

  imports = [
    ./modules/programs
    ./modules/gtk.nix
    ./modules/qt.nix
    ./modules/dconf.nix
    ./modules/environment.nix
    ./modules/portals.nix
    ./modules/defaults.nix
#    ./modules/hyprland-plugins.nix

  # DOTS
    ./dotfiles/dotfiles.nix
  ];

}
