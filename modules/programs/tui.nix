{ pkgs, inputs, ... }:

{
    home.packages = with pkgs; [
      bluetui
      wiremix
      inputs.wlctl.packages.${pkgs.stdenv.hostPlatform.system}.default
      inputs.otter-launcher.packages.${pkgs.stdenv.hostPlatform.system}.default
      yazi
      clipse
      btop
      cowsay
      tty-clock
    ];
  }
