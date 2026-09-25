{ config, pkgs, lib, inputs, ... }:

{
  environment.systemPackages = [
    pkgs.game-devices-udev-rules
    pkgs.steam-devices-udev-rules
    ];

  programs.steam.enable = true;
  programs.gamemode.enable = true;

  hardware.uinput.enable = true;

  programs.gamescope = {
    enable = true;
    capSysNice = false;
    enableWsi = true;
    package = pkgs.gamescope_git;
  }; 
}
