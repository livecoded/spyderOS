{ config, lib, pkgs, ... }:

{

	fileSystems."/mnt/hdd" = {
		device = "/dev/disk/by-uuid/EFFF-F48F";
		fsType = "exfat";
		options = [
			"nofail"
			"x-systemd.automount"
			"x-systemd.idle-timeout=10m"
			"x-systemd.device-timeout=3s"
			"x-systemd.mount-timeout=5s"
			"relatime"
			"iocharset=utf8"
			"errors=remount-ro"
			"uid=1000"
			"gid=100"
			"dmask=007"
			"fmask=0113"
		];
	};

	boot.supportedFilesystems = [ "exfat" ];

	systemd.settings.Manager = { 
		DefaultTimeoutStopSec = "10s";
	};
	
	systemd.services.reset-hdd-automount = {
		description = "Reset mnt-hdd automount after system resume if present";
		after = [ "systemd-suspend.service" "systemd-hibernate.service" ];
		wantedBy = [ "systemd-suspend.service" "systemd-hibernate.service" ];
		script = ''
			echo "System resumed: checking for /mnt/hdd disk (UUID: EFFF-F48F)."
			echo "System resumed: checking for jellyfin-container.service."

			waited=0
			while [ ! -e /dev/disk/by-uuid/EFFF-F48F ] && [ "$waited" -lt 15 ]; do
				sleep 1
				waited=$((waited + 1))
			done

			if [ -e /dev/disk/by-uuid/EFFF-F48F ]; then
					echo "Disk found! Restting and restarting mnt-hdd automount and jellyfin-container."
					${pkgs.systemd}/bin/systemctl reset-failed mnt-hdd.automount mnt-hdd.mount || true
					${pkgs.systemd}/bin/systemctl restart mnt-hdd.automount || true
					${pkgs.systemd}/bin/systemctl start mnt-hdd.mount || true
					${pkgs.systemd}/bin/systemctl --machine=spyx@.host --user restart jellyfin-container.service || true
					echo "Successfully reinitialized mnt-hdd automount unit."

					if [ -S /run/user/1000/bus ]; then
						${pkgs.systemd}/bin/systemd-run \
							--machine=spyx@.host \
							--user \
							--quiet \
							--collect \
						${pkgs.libnotify}/bin/notify-send "Storage Ready" "External drive /mnt/hdd has successfully reinitialized." || true
						@{pkgs.systemd}/bin/systemd-run \
							--machine=spyx@.host \
							--user \
							--quiet \
							--collect \
						${pkgs.libnotify}/bin/notify-send "Jellyfin reintialized!" || true
					fi
			else
					echo "Disk /dev/disk/by-uuid/EFFF-F48F not detected. Skipping automount and jellyfin-container reset."
			fi
		'';
		serviceConfig.Type = "oneshot";
	};

	home-manager.users.${config.spyderos.user.name} = { config, ... }: {
		home.file = {
			"videos/Videos" = {
				source = config.lib.file.mkOutOfStoreSymlink "/mnt/hdd/Videos";
			};
			"pictures/Pictures" = {
				source = config.lib.file.mkOutOfStoreSymlink "/mnt/hdd/Pictures";
			};
		};
	};

}
			
