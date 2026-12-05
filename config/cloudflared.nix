{ ... }:

{
	services.cloudflared = {
		enable = true;
		certificateFile = "/home/skowriii/.cloudflared/cert.pem";
		tunnels."6f98b44b-19a7-4684-bee5-0179ee18f700" = {
			default = "http_status:404";
			credentialsFile = "/home/skowriii/.cloudflared/6f98b44b-19a7-4684-bee5-0179ee18f700.json";
			ingress = {
				"ssh.skowriii.com" = "ssh://127.0.0.1:7032";
				"notes.skowriii.com" = "http://127.0.0.1:5117";
				"media.skowriii.com" = "http://127.0.0.1:8096";
			};
		};
	};
}
