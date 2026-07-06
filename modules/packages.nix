{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    rofi
    mpv
    quickshell
    vesktop
    gpu-screen-recorder-gtk
    udiskie
    hyprlock
    inputs.hyprland-preview-share-picker.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

}
