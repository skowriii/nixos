{ pkgs, ... }:

{
	security.rtkit.enable = true;

	services.pipewire = {
		enable = true;
		extraConfig.pipewire."98-crackling-fix"."context.properties" = {
			"default.clock.rate" = 48000;
			"default.clock.quantum" = 96;
			"default.clock.min-quantum" = 96;
			"default.clock.max-quantum" = 128;
		};
		pulse.enable = true;
		alsa = {
			enable = true;
			support32Bit = true;
		};
		wireplumber.enable = true;
	};

	environment.systemPackages = with pkgs; [
		audacity
		kew
		pavucontrol
		picard
		playerctl
	];
}
