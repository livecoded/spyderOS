{ config, pkgs, ... }:

{
  systemd.user.services.jellyfin-container = {
    description = "Rootless Jellyfin Podman Container";
    wantedBy = [ "default.target" ];
    after = [ "network-online.target" ];
		wants = [ "network-online.target" ];
		path = [ "/run/wrappers/bin" ];

    serviceConfig = {
      ExecStartPre = [ 
			"-${pkgs.podman}/bin/podman rm -f jellyfin"
			"${pkgs.coreutils}/bin/test -d /mnt/hdd/Videos"
      ];
			ExecStart = ''
        ${pkgs.podman}/bin/podman run \
          --name=jellyfin \
          -p 8096:8096 \
          -v /home/${config.spyderos.user.name}/jellyfin/config:/config:Z \
          -v /home/${config.spyderos.user.name}/jellyfin/cache:/cache:Z \
					-v /home/${config.spyderos.user.name}/jellyfin/jellyfin-web:/jellyfin/jellyfin-web:ro,z \
          -v /mnt/hdd/Videos:/media:ro \
					-v /mnt/hdd/Pictures:/pictures:ro \
          docker.io/jellyfin/jellyfin:latest
      '';
			ExecStartPost = "-${pkgs.libnotify}/bin/notify-send -a \"Jelyfin\" \"Media server is running on port 8096.\"";
      ExecStop = "${pkgs.podman}/bin/podman stop -t 10 jellyfin";
      Restart = "always";
			RestartSec = "5s";
    };
  };
	users.users.${config.spyderos.user.name}.linger = true;
  # Open the host firewall port
  networking.firewall.allowedTCPPorts = [ 8096 ];
}
