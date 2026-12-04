{ pkgs, ... }: {
	users = {
		users.skowriii = {
			isNormalUser = true;
			group = "skowriii";
			extraGroups = ["wheel" "video" "audio" "input" "networkmanager"];
			shell = pkgs.zsh;
		};
		groups.skowriii = {};
	};

	environment.localBinInPath = true;
}
