{ config, pkgs, lib, ... }:

let
  steamos-session-select = pkgs.writeShellScriptBin "steamos-session-select" ''
    #!/usr/bin/env bash
    steam -shutdown
    '';
in

{
  environment.systemPackages = [
    steamos-session-select
    pkgs.vulkan-tools
    pkgs.mangohud
    ];

  programs.steam.enable = true;
  programs.gamescope.enable = true;
  programs.gamemode.enable = true;


  jovian.decky-loader = {
      enable = true;
      extraPackages = [ pkgs.ffmpeg ];
      user = "furrociuos";
      stateDir = "/home/furrociuos/.config/decky-loader";
    };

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
