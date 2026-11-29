{ config, pkgs, lib, inputs, ... }:

{
  environment.systemPackages = [
    ];

  programs.steam.enable = true;
  programs.gamemode.enable = true;

  hardware.uinput.enable = true;
  hardware.steam-hardware.enable = true;
  services.udev.packages = with pkgs; [
    game-devices-udev-rules
    steam-devices-udev-rules
    ];

  programs.gamescope = {
    enable = true;
    capSysNice = false;
    enableWsi = true;
    package = pkgs.gamescope_git;
  }; 
}
