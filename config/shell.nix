{ pkgs, ... }:

{
	programs = {
		bash = {
			enable = true;
			enableLsColors = true;
			shellAliases = {
				ls = "ls -la";
				vim = "nvim";
			};
			shellInit = ''
				export EDITOR='nvim'
				export NH_FLAKE='/home/skowriii/nixos#skurwiii'
			'';
		};
		nh.enable = true;
	};

	environment.systemPackages = with pkgs; [
		acpi
		acpica-tools
		btop
		cloudflared
		curl
		duf
		git
		lazygit
		ncdu
		sops
		ugrep
		neovim
		wget
	];
}
