{ config, ... }:

  let
    dotfiles = "${config.home.homeDirectory}/nixos-config/dotfiles/config";
    create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
    configs = {
        nvim = "nvim";
        hyprland-preview-share-picker = "hyprland-preview-share-picker";
	      hypr = "hypr";
        quickshell = "quickshell";
        fastfetch = "fastfetch";
        kitty = "kitty";
        btop = "btop";
        fish = "fish";
        mpv = "mpv";
        udiskie = "udiskie";
        yazi = "yazi";
        zed = "zed";
        DankMaterialShell = "DankMaterialShell";
        matugen = "matugen";
        walker = "walker";
        mango = "mango";
        otter-launcher = "otter-launcher";
        umbriel = "umbriel";
      };
  in

{
    xdg.configFile = builtins.mapAttrs (name: subpath: {
      source = create_symlink "${dotfiles}/${subpath}";
      recursive = true;
      }) configs;

    home.file.".config/gamemode.ini".source = create_symlink "${dotfiles}/gamemode.ini";

    home.file = {
      ".themes" = {
        source = ./themes;
        recursive = true;
      };
    };
  }
