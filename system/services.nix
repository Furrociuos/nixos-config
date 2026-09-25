{ pkgs, inputs, lib, ... }:

{

  services.upower.enable = true;
  services.udisks2.enable = true;
  services.gvfs.enable = true;
  services.gnome.gnome-keyring.enable = true;

  services.input-remapper = {
    enable = false;
    enableUdevRules = true;
  };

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

    xdg.portal.wlr = {
      enable = true;
      settings.screencast = {
        chooser_type = "dmenu";
        chooser_cmd = "${lib.getExe pkgs.fuzzel} --dmenu";
      };
    };

  services.ipp-usb.enable = true;

  hardware.sane.enable = true;

  services.udev.extraRules = ''
    SUBSYSTEM=="usb", ATTRS{idVendor}=="18d1", ATTRS{idProduct}=="4ee0", MODE="0666"
  '';
}
