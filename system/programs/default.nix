{ ... }:

{
    imports = [
      ./steam.nix
      ./flatpak.nix
      ./waydroid.nix
    ];

    programs.partition-manager.enable = true;
  }

