{ config, pkgs, inputs, ... }:

{
services.upower.enable = true;
services.udisks2.enable = true;
services.gvfs.enable = true;
services.flatpak.enable = true;
services.gnome.gnome-keyring.enable = true;

xdg.portal = {
  enable = true;
  config.common.default = "*";
  extraPortals = with pkgs; [
    xdg-desktop-portal-gtk
  ];
};

services.udev.extraRules = ''
  KERNEL=="ntsync", MODE="0660", TAG+="uaccess"
  SUBSYSTEM=="usb", ATTRS{idVendor}=="18d1", ATTRS{idProduct}=="4ee0", MODE="0666"
'';
}
