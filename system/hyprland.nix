{ pkgs, inputs, ... }:

{
  imports = [
    inputs.hypr-kdeconnect-fix.nixosModules.default
  ];

  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  services.hypr-kdeconnect-fix.enable = true;
}
