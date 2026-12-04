{ config, osConfig, pkgs, globals, lib, inputs, ... }:

let
	qtCommonSettings = {
		Appearance = {
			icon_theme = "kora";
			standard_dialogs = "xdgdesktopportal";
			style = "Darkly";
			color_scheme_path = "~/.local/share/color-schemes/Matugen.colors";
			custom_palette = true;
		};
		Fonts.general = "\"Inter,12\"";
	};
	mkZenDesktop = profileName: {
		categories = ["Network" "WebBrowser"];
		exec = "zen-beta --name zen-beta -P ${profileName} %U";
		genericName = "Web Browser";
		icon = "zen-browser";
		name = "Zen Browser (${profileName})";
		startupNotify = true;
		settings = {
			StartupWMClass = "zen-beta";
			Version = "1.5";
		};
		terminal = false;
		type = "Application";
	};
in
{
	imports = [inputs.wayland-pipewire-idle-inhibit.homeModules.default];

	home = {
		username = "skowriii";
		homeDirectory = "/home/skowriii";
		stateVersion = "26.11";
		activation = {
			spotifyPrefs = lib.mkIf osConfig.modules.spotify (
				config.lib.dag.entryAfter ["writeBoundary"]
				''mkdir -p "$HOME/.config/spotify"

					if ! grep -q "^storage.size=4096$" "$HOME/.config/spotify/prefs" 2>/dev/null; then
						echo "storage.size=4096" >> "$HOME/.config/spotify/prefs"
					fi''
			);
			footServerSocket = lib.mkIf osConfig.programs.foot.enable (
				config.lib.dag.entryAfter ["writeBoundary"]
					''if ! ${pkgs.systemd}/bin/systemctl --user is-enabled --quiet foot-server.socket; then
							${pkgs.systemd}/bin/systemctl --user enable --now foot-server.socket
						fi''
			);
		};
		file = {
			".gnupg".source =
				config.lib.file.mkOutOfStoreSymlink "${globals.rootDirectory}/.gnupg";
			".ssh".source =
				config.lib.file.mkOutOfStoreSymlink "${globals.rootDirectory}/.ssh";
			dotfiles.source =
				config.lib.file.mkOutOfStoreSymlink "${globals.rootDirectory}/dotfiles";
			Projects.source =
				config.lib.file.mkOutOfStoreSymlink "${globals.rootDirectory}/Projects";
			wallpapers.source =
				config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/wallpapers";
			".gitconfig".source =
				config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.gitconfig";
			".local/bin/change-brightness".source =
				config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.local/bin/change-brightness.sh";
			".local/bin/pwall".source =
				config.lib.file.mkOutOfStoreSymlink "${globals.rootDirectory}/Projects/Tools/Bash/PauseWallpaper/pwall.sh";
			".task".source =
				config.lib.file.mkOutOfStoreSymlink "${globals.rootDirectory}/.task";
			".zsh".source =
				config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.zsh";
			".zshrc".source =
				config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.zshrc";
			".zshenv".source =
				config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.zshenv";
			".local/bin/sscli".source =
				config.lib.file.mkOutOfStoreSymlink
					"${globals.rootDirectory}/Projects/Applications/QML/ss/Scripts/sscli/sscli.sh";
			".tmux.conf" = lib.mkIf osConfig.modules.tmux {
					source = config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.tmux.conf";
				};
			".password-store".source =
				config.lib.file.mkOutOfStoreSymlink "${globals.rootDirectory}/.password-store";
			".local/bin/tresolution".source =
				config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.local/bin/tresolution.sh";
			".local/bin/check-kernel-version".source =
				config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.local/bin/check-kernel-version.py";
			".local/share/osu" = lib.mkIf osConfig.modules.osu-lazer {
					source = config.lib.file.mkOutOfStoreSymlink "${globals.rootDirectory}/Games/osu";
				};
		};
		pointerCursor = {
			enable = true;
			x11.enable = true;
			hyprcursor.enable = true;
			gtk.enable = true;
			package = pkgs.bibata-cursors;
			name = "Bibata-Modern-Classic";
			size = 24;
		};
	};

	xdg = {
		configFile = {
			fuzzel = {
				source = config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.config/fuzzel";
				force = true;
			};
			hypr = {
				source = config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.config/hypr";
				force = true;
			};
			matugen = {
				source = config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.config/matugen";
				force = true;
			};
			mpv = {
				source = config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.config/mpv";
				force = true;
			};
			waypaper = {
				source = config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.config/waypaper";
				force = true;
			};
			btop = {
				source = config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.config/btop";
				force = true;
			};
			ncdu = {
				source = config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.config/ncdu";
				force = true;
			};
			foot = {
				source = config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.config/foot";
				force = true;
			};
			bleachbit = {
				source = config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.config/bleachbit";
				force = true;
			};
			"quickshell/ss" = {
				source = config.lib.file.mkOutOfStoreSymlink "${globals.rootDirectory}/Projects/Applications/QML/ss";
				force = true;
			};
			nvim = lib.mkIf osConfig.modules.neovim {
				source = config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.config/nvim";
				force = true;
			};
			easyeffects = lib.mkIf osConfig.modules.easyeffects {
				source = config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.config/easyeffects";
				force = true;
			};
			tmux = lib.mkIf osConfig.modules.tmux {
				source = config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.config/tmux";
				force = true;
			};
			smug = lib.mkIf osConfig.modules.tmux {
				source = config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.config/smug";
				force = true;
			};
			"OpenTabletDriver/Plugins" = lib.mkIf osConfig.modules.opentabletdriver {
				source =
					config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.config/OpenTabletDriver/Plugins";
				force = true;
			};
			"OpenTabletDriver/Presets" = lib.mkIf osConfig.modules.opentabletdriver {
				source =
					config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.config/OpenTabletDriver/Presets";
				force = true;
			};
			"OpenTabletDriver/settings.json" = lib.mkIf osConfig.modules.opentabletdriver {
				source =
					config.lib.file.mkOutOfStoreSymlink
					"${globals.dotfilesDirectory}/home/.config/OpenTabletDriver/settings.json";
				force = true;
			};
			spotdl = lib.mkIf osConfig.modules.spotify {
				source = config.lib.file.mkOutOfStoreSymlink "${globals.dotfilesDirectory}/home/.config/spotdl";
				force = true;
			};
			zen = {
				source = config.lib.file.mkOutOfStoreSymlink "${globals.rootDirectory}/.zen";
				force = true;
			};
		};
		userDirs = {
			enable = true;
			createDirectories = true;
			package = pkgs.xdg-user-dirs-gtk;
			desktop = "${config.home.homeDirectory}/Pulpit";
			documents = "${config.home.homeDirectory}/Dokumenty";
			download = "${config.home.homeDirectory}/Pobrane";
			music = "${config.home.homeDirectory}/Muzyka";
			pictures = "${config.home.homeDirectory}/Obrazy";
			projects = null;
			publicShare = null;
			templates = null;
			videos = "${config.home.homeDirectory}/Wideo";
		};
		desktopEntries = {
			zen-irld1337 = mkZenDesktop "irld1337";
			zen-lacadmin = mkZenDesktop "lacadmin";
		};
	};

	systemd.user = {
		services = {
			change-brightness = {
				Unit.Description = "Change brightness at 8 AM and 10 PM every day";
				Service = {
					Type = "oneshot";
					ExecStart = "%h/.local/bin/change-brightness";
				};
			};
			ss = {
				Unit = {
					Description = "Launch \"ss\" Quickshell configuration in \"no-duplicate\" mode";
					After = ["graphical-session.target" "hyprland-session.target"];
				};
				Service = {
					Type = "exec";
					ExecStart = "%h/.local/bin/sscli s -n";
					KillMode = "process";
				};
				Install.WantedBy = ["graphical-session.target" "hyprland-session.target"];
			};
			check-kernel-version = {
				Unit = {
					Description = "Check kernel version every hour";
					After = ["graphical-session.target" "hyprland-session.target"];
				};
				Service = {
					Type = "oneshot";
					ExecStart = "%h/.local/bin/check-kernel-version";
				};
			};
		};
		targets.hyprland-session = {
			Unit = {
				Description = "Hyprland session";
				BindsTo = "graphical-session.target";
				Wants = "graphical-session-pre.target";
				After = "graphical-session-pre.target";
				PropagatesStopTo = "graphical-session.target";
			};
		};
		timers = {
			change-brightness = {
				Unit = {
					Description = "Change brightness at 8 AM and 10 PM every day";
					After = ["multi-user.target"];
				};
				Timer = {
					OnCalendar = ["*-*-* 8:00" "*-*-* 22:00"];
					AccuracySec = "1us";
					Persistent = true;
					Unit = "change-brightness.service";
				};
				Install.WantedBy = ["timers.target"];
			};
			check-kernel-version = {
				Unit = {
					Description = "Check kernel version every hour";
					After = ["graphical-session.target" "hyprland-session.target"];
				};
				Timer = {
					OnCalendar = "hourly";
					AccuracySec = "1us";
					Persistent = true;
					Unit = "check-kernel-version.service";
				};
				Install.WantedBy = ["timers.target"];
			};
		};
	};

	gtk = {
		enable = true;
		theme = {
			package = pkgs.adw-gtk3;
			name = "adw-gtk3-dark";
		};
		iconTheme = {
			package = pkgs.kora-icon-theme;
			name = "kora";
		};
		font = {
			name = "Inter";
			size = 12;
		};
		gtk3.extraCss = "@import \"colors.css\";";
		gtk4.extraCss =
			"@import url(\"${pkgs.adw-gtk3}/share/themes/adw-gtk3-dark/gtk-4.0/gtk.css\");\n@import \"colors.css\";";
		colorScheme = "dark";
	};

	qt = {
		enable = true;
		platformTheme.name = "qtct";
		qt5ctSettings = qtCommonSettings;
		qt6ctSettings = qtCommonSettings;
		style.package = pkgs.darkly;
	};

	services = {
		spotifyd = lib.mkIf osConfig.modules.spotify {
			enable = true;
			settings = {
				global = {
					zeroconf_port = 9385;
					bitrate = 96;
					initial_volume = 70;
				};
			};
		};
		wayland-pipewire-idle-inhibit = {
			enable = true;
			systemdTarget = "hyprland-session.target";
			settings = {
				idle_inhibitor = "wayland";
				node_blacklist = [{ name = "spotify"; }];
			};
		};
	};
}
