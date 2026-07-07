{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    mpv
    vesktop
    gpu-screen-recorder-gtk
    udiskie
  ];

}
