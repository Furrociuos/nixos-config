{ config, ... }:

  let
    dotfiles = "${config.home.homeDirectory}/nixos-config/dotfiles/config";
    create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
    configs = {
        nvim = "nvim";
        hyprland-preview-share-picker = "hyprland-preview-share-picker";
	      hypr = "hypr";
        quickshell = "quickshell";
        matugen = "matugen";
        fastfetch = "fastfetch";
        kitty = "kitty";
        btop = "btop";
        clipse = "clipse";
        fish = "fish";
        Kvantum = "Kvantum";
        mako = "mako";
        mpv = "mpv";
        spicetify = "spicetify";
        udiskie = "udiskie";
        vsfetch = "vsfetch";
        wallpaper-picker = "wallpaper-picker";
        xdg-desktop-portal = "xdg-desktop-portal";
        yazi = "yazi";
        rofi = "rofi";
        zed = "zed";
        swaync = "swaync";
      };
  in

{
    xdg.configFile = builtins.mapAttrs (name: subpath: {
      source = create_symlink "${dotfiles}/${subpath}";
      recursive = true;
      }) configs;

    home.file.".config/gamemode.ini".source = create_symlink "${dotfiles}/gamemode.ini";
  }
