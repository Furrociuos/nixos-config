{ pkgs, inputs, lib, ... }:

{

  imports = [ inputs.gamepad-osk.nixosModules.default ];

  services.accounts-daemon.enable = true;
  services.upower.enable = true;
  services.udisks2.enable = true;
  services.gvfs.enable = true;
  services.gnome.gnome-keyring.enable = true;
  programs.seahorse.enable = true;

  services.mysql = {
  enable = true;
  package = pkgs.mariadb;
  };

  services.input-remapper = {
    enable = false;
    enableUdevRules = false;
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

  hardware.sane.enable = true;

  programs.gamepad-osk.enable = true;

  services.udev.extraRules = ''
    SUBSYSTEM=="usb", ATTRS{idVendor}=="057e", ATTRS{idProduct}=="3000", MODE="0666"
    SUBSYSTEM=="usb", ATTRS{idVendor}=="1209", ATTRS{idProduct}=="5f1e", MODE="0660", GROUP="users"
  '';
}
