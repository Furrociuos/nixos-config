{ ... }:

{
  security.polkit.enable = true;
  security.sudo = {
    enable = true;
    extraConfig = ''
      Defaults pwfeedback
    '';
  };
  security.pam.services.login.enableGnomeKeyring = true; # or your display manager's PAM service
}
