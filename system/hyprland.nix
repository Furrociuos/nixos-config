{ pkgs, inputs, ... }:

{
  imports = [
    inputs.hypr-kdeconnect-fix.nixosModules.default
  ];

  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  environment.systemPackages = with pkgs; [
    hyprshutdown
  ];

  services.hypr-kdeconnect-fix.enable = true;
}
