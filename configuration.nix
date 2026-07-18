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
    ./system/virtualisation.nix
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
    ];
  };

  environment.variables = {
      __GL_SHADER_DISK_CACHE_SIZE = 10000000000;
      __GL_SHADER_DISK_CACHE_SKIP_CLEANUP = 1;
      MESA_SHADER_CACHE_MAX_SIZE = "10G";
    };

  environment.sessionVariables = {
      QT_QPA_PLATFORMTHEME = "qt6ct";
  };

  environment.pathsToLink = [
    "/share/applications"
    "/share/xdg-desktop-portal"
    "/share/nautilus-python/extensions"
    "/share/glib-2.0/schemas"
    "/run/user/1000"
  ];

  environment.systemPackages = with pkgs; [
    vim
    lxqt.lxqt-policykit
    android-tools
    gearlever
    _7zz
    discord-rpc
  ];
  
  programs.appimage.enable = true;
  programs.appimage.binfmt = true;

  system.stateVersion = "26.05";

}
