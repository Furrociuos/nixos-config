{
	description = "NixOS System Config";
	inputs = {

# REPOS
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.05";
    chaotic.url = "github:chaotic-cx/nyx/nyxpkgs-unstable";

    ilya-fedin = {
      url = "github:ilya-fedin/nur-repository";
      inputs.nixpkgs.follows = "nixpkgs";
    };

# FLAKES
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dms = {
      url = "github:duxlabs-dev/dux-shell/stable";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    dfiles = {
      url = "github:duxlabs-dev/dux-files";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sysc-greet = {
      url = "github:Nomadcxx/sysc-greet";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    bootvine = {
      url = "git+https://codeberg.org/wvhulle/bootvine";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };

    helium-flake = {
        url = "github:oxcl/nix-flake-helium-browser";
        inputs.nixpkgs.follows = "nixpkgs";
    };

    wlctl = {
        url = "github:aashish-thapa/wlctl";
      };

    dvr-patched = {
      url = "git+https://git.sljusard.com/sljusard/dvr-patched-flake.git";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    gamepad-osk = {
      url = "github:Furrociuos/gamepad-osk-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

# HYPRLAND
    hyprland.url = "github:hyprwm/hyprland";

    hyprland-plugins = {
      url = "github:hyprwm/hyprland-plugins";
      inputs.hyprland.follows = "hyprland";
    };

    hypr-kdeconnect-fix = {
      url = "github:boscovn/hypr-kdeconnect-fix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
	};

	outputs = { self, nixpkgs, nixpkgs-stable, chaotic, home-manager, ... }@ inputs:
  let
    system = "x86_64-linux";
    stable = import nixpkgs-stable {
      inherit system;
      config.allowUnfree = true;
    };
  in {
    nixosConfigurations.Cosmic-Cove = nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = { inherit inputs stable; };
      modules = [
        ./configuration.nix
        chaotic.nixosModules.default
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.furrociuos = import ./home.nix;
            backupFileExtension = "backup";
            extraSpecialArgs = { inherit inputs stable; };
          };
        }
      ];
    };
  };
}
