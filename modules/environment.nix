{ pkgs, ... }:

{
    systemd.user.sessionVariables = {
      PROTON_DISCORD_BRIDGE = 1;
      DISCORD_PIPES = 1;
      PROTON_DLSS_UPGRADE = 1;
      PROTON_ENABLE_WAYLAND = 1;
      QT_WAYLAND_DISABLE_WINDOWDECORATION = 1;
      MOZ_ENABLE_WAYLAND = 1;
      EDITOR = "nvim";
      ELECTRON_OZONE_PLATFORM_HINT = "wayland";
      WAYLANDDRV_PRIMARY_MONITOR = "HDMI-A-2";
    };

}
