{ pkgs, inputs, ... }:

{
  imports = [
    inputs.hypr-kdeconnect-fix.nixosModules.default
  ];

  programs.hyprland = {
    enable = true;
  };

  services.hypr-kdeconnect-fix.enable = true;
}
