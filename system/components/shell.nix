{ pkgs, ... }:

let
  rebuildScript = pkgs.writeShellScriptBin "rebuild" ''
    #!/usr/bin/env bash
      git -C ~/nixos-config add ~/nixos-config/.
      sudo -v
      sudo nixos-rebuild switch --flake ~/nixos-config/#Cosmic-Cove --log-format internal-json |& nom --json
  '';
  upgradeScript = pkgs.writeShellScriptBin "upgrade" ''
    #!/usr/bin/env bash
      git -C ~/nixos-config add ~/nixos-config/.
      sudo nix flake update --flake ~/nixos-config
      sudo nixos-rebuild switch --flake ~/nixos-config/#Cosmic-Cove --log-format internal-json |& nom --json
      flatpak update -y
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
