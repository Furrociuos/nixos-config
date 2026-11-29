{ ... }:

{
    imports = [
# CATEGORIES
    ./gaming.nix
    ./programming.nix
    ./productivity.nix
    ./communication.nix
    ./stable.nix

# UTILITIES
    ./utility.nix
    ./tui.nix
    ./fonts.nix
    ./desktop.nix

# APP SPECIFIC
    ./obs.nix
    ./dux.nix

# BROWSERS
    ./zen-browser.nix
    ./helium.nix
#    ./brave.nix
    ];
  }
