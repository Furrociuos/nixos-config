{ pkgs, inputs, lib, ... }:

{

  services.upower.enable = true;
  services.udisks2.enable = true;
  services.gvfs.enable = true;
  services.gnome.gnome-keyring.enable = true;

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  services.printing = {
    enable = true;
    drivers = with pkgs; [
      cups-filters
      cups-browsed
    ];
  };

  services.ipp-usb.enable = true;

  hardware.sane.enable = true;

  xdg.portal = {
    enable = true;
    wlr.enable = true;
    wlr.settings.screencast = {
        chooser_type = "dmenu";
        chooser_cmd = "${lib.getExe pkgs.fuzzel} --dmenu";
      };
    config.common.default = "*";
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
    ];
  };

  services.udev.extraRules = ''
    SUBSYSTEM=="usb", ATTRS{idVendor}=="18d1", ATTRS{idProduct}=="4ee0", MODE="0666"
  '';
}
