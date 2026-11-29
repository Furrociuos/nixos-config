{ pkgs, ... }:

{
  programs.appimage.enable = true;
  programs.appimage.binfmt = true;

  programs.appimage.package = pkgs.appimage-run.override {
    extraPkgs = with pkgs; pkgs: [
      libepoxy
      libva
      gnutls
      libunwind
      lcms2
      libarchive
      libXv
      libgpg-error
    ];
  };

}
