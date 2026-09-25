{ config, pkgs, inputs, ... }:

{
    imports = [ inputs.ilya-fedin.nixosModules.qt6ct ];

    qt = {
      enable = true;
      platformTheme = "qt5ct";
    };
  }
