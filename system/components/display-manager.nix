{ lib, pkgs, inputs, ... }:

{
imports = [
  inputs.sysc-greet.nixosModules.default
  ];

  services.sysc-greet = {
    enable = true;
    compositor = "hyprland";
  };

  environment.etc."greetd/hyprland-greeter-config.lua".source =
    lib.mkForce ./extras/hyprland-greeter-config.lua;
}
