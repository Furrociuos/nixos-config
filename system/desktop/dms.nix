{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    libinput
  ];

    programs.dms-shell = {
        enable = true;

        systemd = {
            enable = true;
            restartIfChanged = true;
          };

        enableSystemMonitoring = true;
        enableDynamicTheming = true;
        enableAudioWavelength = true;
        enableCalendarEvents = true;
      };
  }
