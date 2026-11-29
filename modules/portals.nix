{ pkgs, inputs, lib, ... }:

{
  xdg.portal = {
    enable = true;
    config.common = {
      default = "hyprland;gtk";
      "org.freedesktop.impl.portal.FileChooser" = [ "dfiles" ];
      "org.freedesktop.impl.portal.ScreenCast" = [ "hyprland" ];
      "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
      "org.freedesktop.impl.portal.RemoteDesktop" = [ "hypr-kdeconnect" ];
    };

    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-wlr
      inputs.hypr-kdeconnect-fix.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}

