# configuration.nix
{ inputs, pkgs, ... }:
{
  imports = [ inputs.mangowm.nixosModules.mango ];

  programs.mango.enable = true; # installs the mango package + registers mango.desktop
}
