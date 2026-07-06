{ pkgs, ... }:

{
  services.cliphist = {
    enable = true;

    systemdTargets = [ "config.wayland.systemd.target" ];

    extraOptions = [
      "max-dedupe-search"
      "10"
      "-max-items"
      "100"
    ];

    allowImages = true;

  };

  services.hypridle.enable = true;
  services.mako.enable = true;

  services.arrpc = {
      enable = true;
      package = pkgs.arrpc;
      systemdTarget = "graphical-session.target";
    };
}
