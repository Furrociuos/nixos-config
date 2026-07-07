{ inputs, pkgs, ... }:

{
  imports = [ inputs.zen-browser.homeModules.beta ];

  home.packages = with pkgs; [
    uget
  ];

  programs.zen-browser = {
    enable = true;

    nativeMessagingHosts = [
      pkgs.uget-integrator
    ];

    profiles.default = {
      sine = {
        enable = true;
      };
      settings = {
        browser = {
          download.panel.shown = false;
          tabs.warnOnClose = false;
          toolbars.bookmarks.visibility = "always";
          toolbars.bookmarks.showOtherBookmarks = false;
        };
        toolkit = {
          legacyUserProfileCustomizations.stylesheets = true;
        };
      };
    };
  };
}
