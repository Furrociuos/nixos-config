{ pkgs, ... }:

{
  imports = [
    ./system/desktop
    ./system/components
    ./system/programs

    ./system/hardware-configuration.nix
    ./system/services.nix
    ./system/nix-conf.nix
    ./system/locale.nix
    ./system/qt.nix
    ./system/appimage-run.nix
  ];

  users.users."furrociuos" = {
    isNormalUser = true;
    description = "furrociuos";
    extraGroups = [
      "networkmanager"
      "wheel"
      "adbusers"
      "monitorize-input"
      "input"
      "gamemode"
      "user-with-access-to-virtualbox"
      "scanner"
      "lp"
    ];
  };

  environment.variables = {
      __GL_SHADER_DISK_CACHE_SIZE = 10000000000;
      __GL_SHADER_DISK_CACHE_SKIP_CLEANUP = 1;
      MESA_SHADER_CACHE_MAX_SIZE = "10G";
    };

  environment.sessionVariables = {
      NAUTILUS_4_EXTENSION_DIR = "${pkgs.nautilus-python}/lib/nautilus/extensions-4";
  };

  environment.pathsToLink = [
    "/share/applications"
    "/share/xdg-desktop-portal"
    "/share/nautilus-python/extensions"
    "/share/glib-2.0/schemas"
    "/run/user/1000"
  ];

  environment.systemPackages = with pkgs; [
    nix-output-monitor
    vim
    lxqt.lxqt-policykit
    android-tools
    _7zz
    discord-rpc
    game-devices-udev-rules
    kdePackages.kio
    kdePackages.kio-fuse
    kdePackages.kio-extras
    exfatprogs
  ];
  
  programs.dconf.enable = true;

  hardware.firmware = [ pkgs.sof-firmware ];

  environment.etc."xdg/menus/applications.menu".source = "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";

  system.stateVersion = "26.05";
}
