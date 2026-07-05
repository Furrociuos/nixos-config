{ config, pkgs, ... }:

{
  security.polkit.enable = true;
  security.sudo = {
      enable = true;
      extraConfig = ''
        Defaults pwfeedback
      '';
    };
}
