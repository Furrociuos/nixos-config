# configuration.nix
{ inputs, pkgs, lib, ... }:
{
  imports = [ inputs.mangowm.nixosModules.mango ];

  programs.mango.enable = true; # installs the mango package + registers mango.desktop
}
