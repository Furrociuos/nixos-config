{ config, pkgs, lib, inputs, ... }:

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
    pkgs.heroic
    pkgs.steam-devices-udev-rules
    ];

  programs.steam.enable = true;
  programs.steam.package = (import inputs.nixpkgs { system = pkgs.system; config.allowUnfree = true; }).steam;
  programs.gamemode.enable = true;

  hardware.uinput.enable = true;

  programs.gamescope = {
    enable = true;
    capSysNice = false;
    enableWsi = true;
  }; 

  jovian.decky-loader = {
      enable = true;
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
