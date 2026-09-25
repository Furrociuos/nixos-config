{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    (discord.override {
        withVencord = true;
      })
    ferdium
  ];
}
