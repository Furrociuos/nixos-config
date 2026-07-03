{ config, pkgs, lib, ... }:

let
  steamos-session-select = pkgs.writeShellScriptBin "steamos-session-select" ''
    #!/usr/bin/env bash
    steam -shutdown
    '';
in

{
  environment.systemPackages = [ steamos-session-select ];

  programs.steam = {
      enable = true;
    };
  programs.gamescope.enable = true;
  
  jovian.decky-loader.enable = true;
  jovian.decky-loader.user = "furrociuos";

  systemd.services.steam-cef-debug = lib.mkIf config.jovian.decky-loader.enable {
    description = "Create Steam CEF debugging file";
    serviceConfig = {
      Type = "oneshot";
      User = "furrociuos";
      ExecStart = "/bin/sh -c 'mkdir -p ~/.steam/steam && [ ! -f ~/.steam/steam/.cef-enable-remote-debugging ] && touch ~/.steam/steam/.cef-enable-remote-debugging || true'";
    };
    wantedBy = [ "multi-user.target" ];
  };

}
