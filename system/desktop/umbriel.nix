{ pkgs, inputs, ... }:

{
  imports = [ inputs.umbriel.nixosModules.default ];

  environment.systemPackages = with pkgs; [
    
  ];
  
  programs.umbriel = {
    enable = true;
  };
}
