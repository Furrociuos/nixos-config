{ config, pkgs, ... }:

{
    home.packages = with pkgs; [
      kdePackages.qt6ct
      qt6Packages.qtstyleplugin-kvantum
    ];

      qt = {
      enable = true;
      platformTheme.name = "qt6ct";

      qt6ctSettings = {
        Appearance = {
            color_scheme_path = "/home/furrociuos/.config/qt6ct/colors/matugen.conf";
            custom_palette = true;
            icon_theme = config.gtk.iconTheme.name;
            standard_dialogs = "gtk3";
            style = "Fusion";
          };
          
        Fonts = {
            fixed = "\"Fira Sans,12\"";
            general = "\"Fira Sans,12\"";
          };
        };

      kde.settings.kdeglobals = {
        General.TerminalApplication = "kitty";
        };
    };
  }
