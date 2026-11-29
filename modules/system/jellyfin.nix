{ config, pkgs, ... }:

{
  systemd.user.services.jellyfin-container = {
    description = "Rootless Jellyfin Podman Container";
    wantedBy = [ "default.target" ];
    after = [ "network.target" ];
		path = [ "/run/wrappers/bin" ];

    serviceConfig = {
      ExecStartPre = "-${pkgs.podman}/bin/podman rm -f jellyfin";
      ExecStart = ''
        ${pkgs.podman}/bin/podman run \
          --name=jellyfin \
          -p 8096:8096 \
          -v /home/${config.spyderos.user.name}/jellyfin/config:/config:Z \
          -v /home/${config.spyderos.user.name}/jellyfin/cache:/cache:Z \
					-v /home/${config.spyderos.user.name}/jellyfin/jellyfin-web:/jellyfin/jellyfin-web:ro,z \
          -v /mnt/hdd/Videos:/media:ro,z \
					-v /mnt/hdd/Pictures:/pictures:ro,z \
          docker.io/jellyfin/jellyfin:latest
      '';
      ExecStop = "${pkgs.podman}/bin/podman stop -t 10 jellyfin";
      Restart = "always";
    };
  };

  # Open the host firewall port
  networking.firewall.allowedTCPPorts = [ 8096 ];
}
