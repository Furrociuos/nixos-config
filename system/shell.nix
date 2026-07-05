{ config, pkgs, ... }:

let
  rebuildScript = pkgs.writeShellScriptBin "rebuild" ''
    #!/usr/bin/env bash
      git -C ~/home-manager add ~/home-manager/.
      sudo nixos-rebuild switch --flake ~/home-manager#cosmic-cove
  '';
  upgradeScript = pkgs.writeShellScriptBin "upgrade" ''
    #!/usr/bin/env bash
      git -C ~/home-manager add ~/home-manager/.
      sudo nix flake update --flake ~/home-manager
      sudo nixos-rebuild switch --flake ~/home-manager#cosmic-cove
      flatpak update
      protonplus update all
  '';
  in
{
  programs.fish.enable = true;
  programs.bash = {
  interactiveShellInit = ''
    if [[ $(${pkgs.procps}/bin/ps --no-header --pid=$PPID --format=comm) != "fish" && -z ''${BASH_EXECUTION_STRING} ]]
    then
      shopt -q login_shell && LOGIN_OPTION='--login' || LOGIN_OPTION=""
      exec ${pkgs.fish}/bin/fish $LOGIN_OPTION
    fi
  '';
  };

  environment.systemPackages = [
    rebuildScript
    upgradeScript
  ];
}
