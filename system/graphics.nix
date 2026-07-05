{ config, pkgs, ... }:

{
    hardware.graphics = {
        enable = true;
        enable32Bit = true;
        extraPackages = with pkgs; [
          intel-media-driver
          intel-vaapi-driver
          nvidia-vaapi-driver
          libvdpau-va-gl
        ];
      };

    services.xserver.videoDrivers = ["nvidia"];

    hardware.nvidia = {
        modesetting.enable = true;
        powerManagement.enable = true;
        powerManagement.finegrained = true;
        open = true;
        nvidiaSettings = false;
        package = config.boot.kernelPackages.nvidiaPackages.latest;
      };

    hardware.nvidia.prime = {
      offload = {
          enable = true;
          enableOffloadCmd = true;
        };

      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";

      };
  }
