{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    ferdium
    vesktop
  ];
}
