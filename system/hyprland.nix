{ inputs, ... }:

{
  imports = [
    inputs.hypr-kdeconnect-fix.nixosModules.default
  ];

  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  services.hypr-kdeconnect-fix.enable = true;

  networking.firewall = {
    allowedTCPPorts = [ 7110 7114 ];
    allowedUDPPorts = [ 5353 7113 ];
  };
}
