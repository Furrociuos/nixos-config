{ pkgs, ... }:

{

  boot = {
    loader.systemd-boot.enable = true;
    loader.efi.canTouchEfiVariables = true;
    kernelPackages = pkgs.linuxPackages_latest;
    kernelModules = [ "ntsync" ];
    kernelParams = [
      "intel_pstate=disable"
      "quiet"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=auto"
    ];

    plymouth = {
      enable = true;
    };

    consoleLogLevel = 3;

  };
}
