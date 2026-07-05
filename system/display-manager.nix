{ pkgs, inputs, ... }:

{
  imports = [ inputs.qylock.nixosModules.default ];

  programs.qylock = {
    enable = true;
    theme = "enfield";
    quickshell.enable = true;
  };

  services.displayManager.sddm = {
      enable = true;
      wayland = {
          enable = true;
          compositor = "kwin";
        };
    };
}
