{ config, pkgs, ... }:

{
	services.logind.settings.Login = {
			HandlePowerKey="suspend";
			KillUserProcesses=false;
	};

	services.upower.enable = true;

	services.throttled = {
		enable = true;
		extraConfig = ''
     [GENERAL]
     Enabled: True
     Sysfs_Power_Path: /sys/class/power_supply/AC*/online
     Autoreload: True

     [AC]
     Update_Rate_s: 5
     PL1_Tdp_W: 25
     PL1_Duration_s: 28
     PL2_Tdp_W: 30
     PL2_Duration_S: 0.002
     Trip_Temp_C: 90
     cTDP: 0
     Disable_BDPROCHOT: False

     [BATTERY]
     Update_Rate_s: 30
     PL1_Tdp_W: 15
     PL1_Duration_s: 28
     PL2_Tdp_W: 20
     PL2_Duration_S: 0.002
     Trip_Temp_C: 80
     cTDP: 0
     Disable_BDPROCHOT: False

     [UNDERVOLT.AC]
     CORE: -75
     GPU: -50
     CACHE: -75
     UNCORE: -50
     ANALOGIO: 0

     [UNDERVOLT.BATTERY]
     CORE: -50
     GPU: -30
     CACHE: -50
     UNCORE: -30
     ANALOGIO: 0
    '';
	};
	
	services.flatpak.enable = true;

	services.sunshine = {
		enable = true;
		openFirewall = true;
	};

	services.openssh = {
		enable = true;
		settings = {
			PermitRootLogin = "no";
			PasswordAuthentication = false;
		};
	};

	# Enable Avahi for network printer discovery
	services.avahi = {
  	enable = true;
  	nssmdns4 = true;
  	openFirewall = true;
	};

	services.printing = {
		enable = true;
	};
	
	services.fwupd.enable = true;
	
	systemd.services.flake-update = {
		serviceConfig = {
			Type = "oneshot";
			User = "${config.spyderos.user.name}";
			WorkingDirectory = "/home/${config.spyderos.user.name}/spyderOS";
		};
		path = [ pkgs.nix pkgs.git ];
		script = ''
			nix --extra-experimental-features 'nix-command flakes' flake update
			git diff --quiet HEAD -- flake.lock || {
				git add flake.lock
				git commit -m "Update: Flake.lock updated successfully!"
			}
		'';
	};

	systemd.services.nixos-upgrade = {
  	requires = [ "flake-update.service" ];
  	after = [ "flake-update.service" ];
	};
		
	system.autoUpgrade = {
    enable = true;
    flake = "/home/${config.spyderos.user.name}/spyderOS#spyxnix"; # Ensure this points to your actual flake directory on disk
    flags = [ "-L" ];

    # Update exactly on Mon at 07:00:00 local time
    dates = "Mon *-*-* 07:00:00"; 

    # Spread the download load across a 15-minute window
    randomizedDelaySec = "15min"; 
  };
	
	systemd.services.disable-xhc-wakeup	= {
		description = "Disable XHC sleep wakeup trigger";
  	wantedBy = [ "multi-user.target" ];
  	serviceConfig = {
    	Type = "oneshot";
    	ExecStart = "${pkgs.bash}/bin/bash -c 'echo XHC > /proc/acpi/wakeup'";
    	RemainAfterExit = true;
		};
  };

	nix.settings = {
		experimental-features = [ "nix-command" "flakes" ];
		auto-optimise-store = true;

  # Bypasses sudo requirement for builds
		trusted-users = [ "root" "${config.spyderos.user.name}" ];
	};

}
