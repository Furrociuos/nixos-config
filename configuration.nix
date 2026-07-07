{ pkgs, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    ./system/hardware-configuration.nix
    ./system/services.nix
    ./system/shell.nix
    ./system/graphics.nix
    ./system/steam.nix
    ./system/bluetooth.nix
    ./system/power-management.nix
    ./system/bootloader.nix
    ./system/display-manager.nix
    ./system/security.nix
    ./system/nix-conf.nix
    ./system/locale.nix
    ./system/networking.nix
    ./system/hyprland.nix
    ./system/distrobox.nix
  ];

  users.users."furrociuos" = {
    isNormalUser = true;
    description = "furrociuos";
    extraGroups = [
      "networkmanager"
      "wheel"
      "adbusers"
      "monitorize-input"
    ];
  };

  environment.variables = {
      __GL_SHADER_DISK_CACHE_SIZE = 10000000000;
      __GL_SHADER_DISK_CACHE_SKIP_CLEANUP = 1;
    };

  environment.sessionVariables = {
      QT_QPA_PLATFORMTHEME = "qt6ct";
  };

  environment.pathsToLink = [
    "/share/applications"
    "/share/xdg-desktop-portal"
  ];

  environment.systemPackages = with pkgs; [
    vim
    git
    cargo
    ffmpeg
    appimage-run
    lxqt.lxqt-policykit
    android-tools
    gearlever
    _7zz
  ];

  system.stateVersion = "26.05";

}
