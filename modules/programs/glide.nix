{ inputs, pkgs, ... }:

{
  imports = [ inputs.glide.homeModules.default ];

  home.packages = with pkgs; [
    pywalfox-native
  ];

  programs.glide-browser = {
    enable = true;
    nativeMessagingHosts = [
      pkgs.uget-integrator
      pkgs.pywalfox-native
    ];
  };

}
