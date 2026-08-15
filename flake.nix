{
	description = "NixOS System Config";
	inputs = {

# REPOS
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    chaotic.url = "github:chaotic-cx/nyx/nyxpkgs-unstable";

    jovian = {
      url = "github:Jovian-Experiments/Jovian-NixOS";
      inputs.nixpkgs.follows = "nixpkgs";
    };

# FLAKES
    nautilus-my-computer.url = "github:yannmasoch/nautilus-my-computer?dir=packaging/nix";
    noctalia.url = "github:noctalia-dev/noctalia/cachix";

    home-manager = {
      url = "github:nix-community/home-manager";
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

    mangowm = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    wlctl = {
        url = "github:aashish-thapa/wlctl";
      };

    boilr-custom = {
      url = "github:Furrociuos/BoilR";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    vk-layer-flimes = {
      url = "github:Furrociuos/vk-layer-flimes";
    };

    dvr-patched = {
      url = "git+https://git.sljusard.com/sljusard/dvr-patched-flake.git";
      inputs.nixpkgs.follows = "nixpkgs";
    };

##  HYPRLAND
    hyprland.url = "github:hyprwm/Hyprland";

    hyprland-plugins = {
      url = "github:hyprwm/hyprland-plugins";
      inputs.hyprland.follows = "hyprland";
    };
    
    hypr-dynamic-cursors = {
      url = "github:VirtCode/hypr-dynamic-cursors";
      inputs.hyprland.follows = "hyprland";
    };

    hyprland-scrolloverview = {
        url = "github:yayuuu/hyprland-scroll-overview";
        inputs.hyprland.follows = "hyprland";
    };

    hyprland-preview-share-picker = {
      url = "git+https://github.com/WhySoBad/hyprland-preview-share-picker?submodules=1";
      inputs.nixpkgs.follows = "nixpkgs";
    };

	};

	outputs = { self, nixpkgs, chaotic, home-manager, jovian, ... }@ inputs: {
		nixosConfigurations.Cosmic-Cove = nixpkgs.lib.nixosSystem {
			system = "x86_64-linux";
			specialArgs = { inherit inputs; };
			modules = [
				./configuration.nix
        chaotic.nixosModules.default
				home-manager.nixosModules.home-manager
        { nixpkgs.overlays = [ jovian.overlays.default ]; }
        "${jovian}/modules/decky-loader.nix"
				{
					home-manager = {
						useGlobalPkgs = true;
						useUserPackages = true;
						users.furrociuos = import ./home.nix;
						backupFileExtension = "backup";
						extraSpecialArgs = { inherit inputs; };
					};
				}
			];
		};
	};
}
