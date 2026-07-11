{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    mpv
    gpu-screen-recorder-gtk
    udiskie
    (discord.override {
        withOpenASAR = true;
        withVencord = true;
      })
  ];

}
