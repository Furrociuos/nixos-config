{ ... }:

{
    imports = [
      ./security.nix
      ./bluetooth.nix
      ./bootloader.nix
      ./networking.nix
      ./display-manager.nix
      ./power-management.nix
      ./graphics.nix
      ./shell.nix
      ./filesystem.nix
    ];
  }
