{
	inputs = {
		nixpkgs.url = "https://channels.nixos.org/nixos-unstable-small/nixexprs.tar.xz";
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
		spicetify-nix = {
			url = "github:Gerg-L/spicetify-nix";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		nix-index-database = {
			url = "github:nix-community/nix-index-database";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		sops-nix = {
			url = "github:Mic92/sops-nix";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		jagex-launcher = {
			url = "github:Kahnix/jagex-launcher-nix/nixpkgs-runelite";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		wayland-pipewire-idle-inhibit = {
			url = "github:rafaelrc7/wayland-pipewire-idle-inhibit";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		ss = {
			url = "github:skowriii/ss/v2026.12.10.1";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				home-manager.follows = "home-manager";
			};
		};
	};

	outputs = inputs@{ self, nixpkgs, ... }: {
		nixosConfigurations.nixbob = nixpkgs.lib.nixosSystem {
			specialArgs = {
				inherit inputs;
				globals = import ./config/shared/globals.nix;
			};
			modules = [
				./sops.nix
				./config/configuration.nix
				inputs.nix-index-database.nixosModules.default
			];
		};
	};
}
