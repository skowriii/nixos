{ pkgs, config, ... }:

let
	spotdlConfig = pkgs.writeText "spotdl-config.json" (builtins.toJSON {
		client_id = null;
		client_secret = null;
		auth_token = null;
		user_auth = false;
		headless = false;
		cache_path = "/home/skowriii/.config/spotdl/.spotipy";
		no_cache = false;
		max_retries = 3;
		use_cache_file = false;
		audio_providers = ["youtube-music" "youtube" "soundcloud" "bandcamp" "piped"];
		lyrics_providers = ["synced"];
		genius_token = null;
		playlist_numbering = false;
		playlist_retain_track_covers = false;
		scan_for_songs = false;
		m3u = false;
		output = "{artists} - {title}.{output-ext}";
		overwrite = "skip";
		search_query = null;
		ffmpeg = "${pkgs.ffmpeg}/bin/ffmpeg";
		bitrate = "128k";
		ffmpeg_args = null;
		format = "flac";
		save_file = null;
		filter_results = true;
		album_type = null;
		threads = 4;
		cookie_file = null;
		restrict = null;
		print_errors = false;
		sponsor_block = false;
		preload = false;
		archive = null;
		load_config = true;
		log_level = "INFO";
		simple_tui = false;
		fetch_albums = false;
		id3_separator = "/";
		ytm_data = false;
		add_unavailable = false;
		generate_lrc = false;
		force_update_metadata = false;
		only_verified_results = false;
		sync_without_deleting = false;
		max_filename_length = null;
		yt_dlp_args = null;
		detect_formats = null;
		save_errors = null;
		ignore_albums = null;
		proxy = null;
		skip_explicit = false;
		log_format = null;
		redownload = false;
		skip_album_art = false;
		create_skip_file = false;
		respect_skip_file = false;
		sync_remove_lrc = false;
		web_use_output_dir = false;
		port = 8800;
		host = "localhost";
		keep_alive = false;
		enable_tls = false;
		key_file = null;
		cert_file = null;
		ca_file = null;
		allowed_origins = null;
		keep_sessions = false;
		force_update_gui = false;
		web_gui_repo = null;
		web_gui_location = null;
	});
	sync-favorites = pkgs.writeShellScriptBin "sync-favorites"
	''SF_SAVED_LOCATION="/mnt/music/saved"
SF_SAVED_FILE="saved.m3u8";
SF_SAVED_NEW="saved-new.m3u8";
source "${config.sops.templates."spotdl.env".path}"

function log()
{
	echo "[sync-favorites] $@"
}

if [[ ! -d "$SF_SAVED_LOCATION" ]]; then
	log "\"''${SF_SAVED_LOCATION}\" doesn't exist! creating..."
	mkdir "$SF_SAVED_LOCATION"
fi

log "moving into \"''${SF_SAVED_LOCATION}\"..."
cd "$SF_SAVED_LOCATION" || exit 1
rm -f -- "$SF_SAVED_NEW" || exit 1

log "syncing saved..."
if ${pkgs.spotdl}/bin/spotdl \
	--client-id "$SPOTDL_CLIENT_ID" \
	--client-secret "$SPOTDL_CLIENT_SECRET" \
	--user-auth \
	--simple-tui \
	--threads 1 \
	--save-file saved.spotdl \
	--preload \
	--m3u "$SF_SAVED_NEW" \
	--playlist-retain-track-cover \
	--generate-lrc \
	--create-skip-file \
	--respect-skip-file \
	--headless \
	sync saved "$@"
then
	if [[ ! -f "$SF_SAVED_NEW" ]]; then
		log "SpotDL did not create $SF_SAVED_NEW"
		exit 1
	fi

	mv -f -- "$SF_SAVED_NEW" "$SF_SAVED_FILE" || exit 1
	log "syncing successful!"
	exit 0
else
	log "syncing failed!"

	exit 1
fi'';
in
{
	environment.systemPackages = with pkgs; [spotdl ffmpeg sync-favorites];

	systemd.user = {
		services.sync-favorites = {
			enable = true;
			description = "Saved playlist sync using SpotDL";
			after = ["multi-user.target" "network-online.target"];
			serviceConfig = {
				Type = "oneshot";
				ExecStart = "${sync-favorites}/bin/sync-favorites";
			};
		};
		timers.sync-favorites = {
			enable = true;
			description = "Timer for Saved playlist sync using SpotDL";
			after = ["multi-user.target" "network-online.target"];
			timerConfig = {
				OnCalendar = "weekly";
				Persistent = true;
				AccuracySec = "1us";
				Unit = "sync-favorites.service";
			};
			wantedBy = ["timers.target"];
		};
		tmpfiles.users.skowriii.rules = [
			"d %h/.config/spotdl 0755 skowriii skowriii -"
			"L+ %h/.config/spotdl/config.json - - - - ${spotdlConfig}"
			"L+ %h/.local/bin/sync-favorites - - - - ${sync-favorites}/bin/sync-favorites"
		];
	};
}
