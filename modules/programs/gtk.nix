{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    papirus-icon-theme
  ];

  home.pointerCursor = {
    gtk.enable = true;
    # x11.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 16;
  };

  gtk = {
    enable = true;

    theme = {
      name = "adw-gtk3-dark";
    };

    iconTheme = {
      package = pkgs.adwaita-icon-theme;
      name = "Papirus";
    };

    font = {
      name = "Fira-Sans";
      size = 12;
    };
  };
}
