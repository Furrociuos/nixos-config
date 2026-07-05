{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    kdePackages.qtstyleplugin-kvantum
  ];

  qt = {
      enable = true;
      platformTheme.name = "kde";
      style.name = "kvantum";

      kde.settings.kdeglobals = {
        General.TerminalApplication = "kitty";
        Icons.Theme = config.gtk.iconTheme.name;
        KDE.widgetStyle = "kvantum";
        };
    };
}
