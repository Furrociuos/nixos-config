{ pkgs, lib, ... }:

{
  xdg.portal = {
    enable = true;
    config.common = {
      default = "kde";
      "org.freedesktop.impl.portal.FileChooser" = [ "kde" ];
      "org.freedesktop.impl.portal.ScreenCast" = [ "umbriel" ];
    };

    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      kdePackages.xdg-desktop-portal-kde
    ];
  };
}

