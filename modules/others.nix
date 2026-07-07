{ pkgs, config, ... }:

let
  luarc = (pkgs.formats.json { }).generate ".luarc.json" {
    workspace.library = [
      "${pkgs.hyprland}/share/hypr/stubs"
    ];
    diagnostics.globals = [ "hl" ];
  };
in
{
  home.file."nixos-config/dotfiles/config/hypr/.luarc.json".source = luarc;


  home.file = {
    ".themes" = {
      source = ../dotfiles/themes;
      recursive = true;
    };
  };
}
