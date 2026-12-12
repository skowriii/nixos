{ config, ... }:

{
	networking = {
		hostName = "skurwiii";
		firewall.enable = true;
		nameservers = ["1.1.1.1" "1.0.0.1"];
		dhcpcd.extraConfig = "nohook resolv.conf";
		networkmanager = {
			enable = true;
			ensureProfiles = {
				environmentFiles = [config.sops.templates."networkmanager.env".path];
				profiles.freewifi = {
						connection = {
							id = "freewifi";
							type = "wifi";
							autoconnect = true;
							autoconnect-priority = 10;
						};
						wifi = {
							mode = "infrastructure";
							ssid = "freewifi";
						};
						wifi-security = {
							auth-alg = "open";
							key-mgmt = "wpa-psk";
							psk = "\${FREEWIFI_PSK}";
						};
						ipv4 = {
							method = "auto";
							dns = "1.1.1.1;1.0.0.1;";
							ignore-auto-dns = true;
						};
						ipv6 = {
							addr-gen-mode = "default";
							method = "auto";
						};
				};
			};
		};
	};
}
