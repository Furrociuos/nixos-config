{ inputs, pkgs, ... }:

{
#  imports = [ inputs.qylock.nixosModules.default ];
#
#  environment.systemPackages = with pkgs; [
#    bibata-cursors
#  ];
#
#  programs.qylock = {
#    enable = true;
#    theme = "pixel-cyberpunk";
#    quickshell.enable = false;
#  };
#
#  services.displayManager.sddm = {
#    enable = true;
#    wayland = {
#      enable = true;
#      compositor = "kwin";
#      };
#  };
  services.displayManager.ly = {
      enable = true;
      x11Support = false;
      settings = {
        bigclock = "en";
        vi_mode = true;
        vi_default_mode = "insert";
        };
    };

  services.displayManager.defaultSession = "hyprland-uwsm";
}
