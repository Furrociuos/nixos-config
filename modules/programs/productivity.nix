{ pkgs, inputs, ... }:

{
    home.packages = with pkgs; [
      libreoffice-qt-stable
      audacity
      ffmpeg
#      inputs.dvr-patched.packages.${pkgs.stdenv.hostPlatform.system}.default
      kdePackages.kdenlive
    ];

    xdg.desktopEntries.davinci-resolve-studio = {
      name = "Davinci Resolve Studio";
      exec = "env __NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia QT_QPA_PLATFORM=xcb davinci-resolve-studio %U";
      icon = "davinci-resolve";  # reuses the icon already installed by the original package
      comment = "Professional video editing, color, effects and audio";
      categories = [ "AudioVideo" "AudioVideoEditing" ];
      terminal = false;
    };
  }
