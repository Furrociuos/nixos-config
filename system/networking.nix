{ pkgs, ... }:

{
  networking.hostName = "Cosmic-Cove"; # Define your hostname.
  networking.networkmanager.enable = true;

  programs.kdeconnect = {
    enable = true;
    package = pkgs.valent;
  };

  networking.firewall = rec {
    allowedTCPPortRanges = [
      {
        from = 1714;
        to = 1764;
      }
    ];
    allowedUDPPortRanges = allowedTCPPortRanges;
  };
}
