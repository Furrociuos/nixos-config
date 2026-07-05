{ config, pkgs, ...}:

{
  services.tlp = {
      enable = true;
      settings = {
        CPU_SCALING_GOVERNOR_ON_AC = "performance";
        CPU_SCALING_GOVERNOR_ON_BAT = "schedutil";
        CPU_SCALING_GOVERNOR_ON_SAV = "powersave";

        INTEL_GPU_MIN_FREQ_ON_AC = 500;
        INTEL_GPU_MAX_FREQ_ON_AC = 1400;
        INTEL_GPU_BOOST_FREQ_ON_AC = 1400;
        };
    };
  services.tlp.pd.enable = true;
}
