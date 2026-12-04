{
	outputs = args@{ self, ... }:
	let inputs = (import ./.tack) { overrides = args.tackOverrides or {}; };
	in {
		nixosConfigurations.nixbob = inputs.nixpkgs.lib.nixosSystem {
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
