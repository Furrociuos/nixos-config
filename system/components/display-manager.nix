{ ... }:

{

services.displayManager.ly = {
    enable = true;
    x11Support = true;
    settings = {
     bigclock = "en";
     vi_mode = true;
     vi_default_mode = "insert";
     session_log = ".local/state/ly-session.log";
     };
  };
}
