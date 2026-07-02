{ config, pkgs, inputs, ... }:


{
  home.username = "furrociuos";
  home.homeDirectory = "/home/furrociuos";

  home.stateVersion = "26.05"; # Please read the comment before changing.

  home.sessionVariables = {
    EDITOR = "nvim";
  };

  programs.home-manager.enable = true;

  imports = [
    ./modules/programs
    ./modules/configs.nix
    ./modules/packages.nix
    ./modules/bin.nix
  ];

}
