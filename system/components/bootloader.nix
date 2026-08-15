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
      "clearcpuid=umip"
    ];

    plymouth = {
      enable = true;
    };
  };
}
