{ pkgs, lib, ... }:

{
  boot = {
    loader.systemd-boot.enable = true;
    loader.efi.canTouchEfiVariables = true;
    kernelPackages = pkgs.linuxPackages_latest;
    kernelModules = [ "ntsync" ];
    kernelParams = [
      "intel_pstate=disable"
      "clearcpuid=umip"
#      "quiet"
#      "rd.udev.log_level=3"
#      "rd.systemd.show_status=auto"
    ];

#    consoleLogLevel = 3;

    plymouth = {
      enable = false;
    };
  };

  services.bootvine.enable = true;

  hardware.cpu.intel.updateMicrocode = true;
}
