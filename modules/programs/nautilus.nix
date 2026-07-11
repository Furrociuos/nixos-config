{ config, pkgs, inputs, ... }:

{
    home.packages = with pkgs; [
      nautilus
      nautilus-python
      nautilus-open-any-terminal
      glib
      gsettings-desktop-schemas
      file-roller
      inputs.nautilus-my-computer.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    systemd.user.sessionVariables = {
      NAUTILUS_4_EXTENSION_DIR = "${pkgs.nautilus-python}/lib/nautilus/extensions-4";
    };
  }
