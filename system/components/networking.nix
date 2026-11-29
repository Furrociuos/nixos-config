{ pkgs, ... }:

{
  networking.hostName = "Cosmic-Cove"; # Define your hostname.
  networking.networkmanager.enable = true;

  programs.kdeconnect = {
    enable = true;
  };

  networking.firewall = rec {
    allowedTCPPortRanges = [
      {
        from = 1714;
        to = 1764;
      }
    ];
    allowedUDPPortRanges = allowedTCPPortRanges;

    allowedTCPPorts = [ 7236 7250 ];
    allowedUDPPorts = [ 7236 ];
  };
}
