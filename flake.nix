{
	description = "NixOS System Config";
	inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    chaotic.url = "github:chaotic-cx/nyx/nyxpkgs-unstable";
    hyprland.url = "github:hyprwm/Hyprland/a0136d8c04687bb36eb8a28eb9d1ff92aea99704";
    qylock.url = "github:Darkkal44/qylock";
    monitorize.url = "github:vinnavannewton/ProjectMonitorize";
    nautilus-my-computer.url = "github:yannmasoch/nautilus-my-computer?dir=packaging/nix";
    davinci-flake.url = "git+https://git.voidarc.co.uk/voidarc/nixos.davinci.git";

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

    wlctl = {
        url = "github:aashish-thapa/wlctl";
      };

    hyprland-preview-share-picker = {
      url = "git+https://github.com/WhySoBad/hyprland-preview-share-picker?submodules=1";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    jovian = {
      url = "github:Jovian-Experiments/Jovian-NixOS";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    boilr-custom = {
      url = "github:Furrociuos/BoilR";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    vk-layer-flimes = {
      url = "github:Furrociuos/vk-layer-flimes";
    };

    hyprland-scrolloverview = {
        url = "github:yayuuu/hyprland-scroll-overview";
        inputs.hyprland.follows = "hyprland";
      };

    hypr-kdeconnect-fix = {
      url = "git+https://github.com/niversesu/hypr-kdeconnect-nix";      # or a github: URL once published
      inputs.nixpkgs.follows = "nixpkgs";
    };
	};

	outputs = { self, nixpkgs, chaotic, home-manager, jovian, ... }@ inputs: {
		nixosConfigurations.cosmic-cove = nixpkgs.lib.nixosSystem {
			system = "x86_64-linux";
			specialArgs = { inherit inputs; };
			modules = [
				./configuration.nix
        chaotic.nixosModules.default
        jovian.nixosModules.default
				home-manager.nixosModules.home-manager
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
