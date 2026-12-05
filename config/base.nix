{ config, lib, pkgs, globals, ... }:

{
	time.timeZone = "Europe/Warsaw";

	i18n = {
		supportedLocales = ["pl_PL.UTF-8/UTF-8" "en_US.UTF-8/UTF-8"];
		defaultLocale = "pl_PL.UTF-8";
	};

	console = {
		enable = true;
		font = "lat2-16";
		keyMap = "pl";
	};

	documentation.nixos.enable = false;

	environment = {
		etc."tuigreet".source = "${globals.dotfilesDirectory}/etc/tuigreet";
		systemPackages = with pkgs; [
			gst_all_1.gstreamer
			gst_all_1.gst-plugins-base
			gst_all_1.gst-plugins-good
			gst_all_1.gst-plugins-bad
			gst_all_1.gst-plugins-ugly
		];
	};

	programs = {
		nh.enable = true;
		gnupg.agent = {
			enable = true;
			enableSSHSupport = true;
		};
		system-config-printer.enable = config.modules.printer;
		nix-index-database.comma.enable = true;
		nix-ld.enable = true;
		tack.enable = true;
	};

	services = {
		auto-cpufreq = {
			enable = true;
			settings = {
				battery = {
					governor = "powersave";
					turbo = "never";
					enable_thresholds = true;
					start_threshold = 20;
					stop_threshold = 80;
				};
				charger = {
					governor = "schedutil";
					turbo = "auto";
				};
			};
		};
		nohang.enable = true;
		irqbalance.enable = true;
		zram-generator = {
			enable = true;
			settings.zram0 = {
				zram-size = "ram";
				compression-algorithm = "zstd";
			};
		};
		libinput.enable = true;
		greetd = lib.mkIf config.modules.displayManager {
			enable = true;
			useTextGreeter = true;
			settings = {
				default_session = {
					user = "greeter";
					command = lib.getExe' pkgs.tuigreet "tuigreet";
				};
			};
		};
		blueman.enable = config.modules.bluetooth;
		printing = lib.mkIf config.modules.printer {
			enable = true;
			cups-pdf.enable = true;
			drivers = with pkgs; [gutenprint hplip splix];
		};
		logind.settings.Login = {
			HandleLidSwitchExternalPower = "lock";
			HandleLidSwitchDocked = "ignore";
		};
		upower.enable = true;
		journald.settings.Journal = {
			SystemMaxUse = "500M";
			RuntimeMaxUse = "100M";
			MaxRetentionSec = "3day";
		};
	};

	systemd = {
		oomd.enable = false;
		services.NetworkManager-wait-online.enable = false;
	};

	hardware = {
		graphics = {
			enable = true;
			enable32Bit = true;
		};
		amdgpu.overdrive.enable = true;
		bluetooth.enable = config.modules.bluetooth;
	};

	system.stateVersion = "26.11";
}
