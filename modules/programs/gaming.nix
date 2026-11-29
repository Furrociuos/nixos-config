{ pkgs, inputs, lib, ... }:

{
  home.packages = with pkgs; [
# LAUNCHERS
    faugus-launcher
    prismlauncher
    moonlight-qt

# EMULATORS
    eden
    dolphin-emu
    (lib.lowPrio dolphin-emu-primehack)

# UTILITY
    protonplus
    vulkan-tools
    mangohud
    ludusavi
    antimicrox
  ];
}
