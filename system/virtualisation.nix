{ pkgs, ... }:

{
    virtualisation.virtualbox.host.enable = true;
    virtualisation.virtualbox.host.enableExtensionPack = true;

    environment.systemPackages = with pkgs; [
      cage
      waydroid-helper
      wlr-randr
    ];

    
    systemd = {
        packages = [ pkgs.waydroid-helper ];
        services.waydroid-mount.wantedBy = [ "multi-user.target" ];
      };

    virtualisation.waydroid = {
        enable = true;
        package = pkgs.waydroid-nftables;
      };
  }
