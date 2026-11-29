{ config, pkgs, ... }:

{
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [ intel-media-driver intel-vaapi-driver libvdpau-va-gl ];
  };
	
	hardware.enableRedistributableFirmware = true;
  
	boot.kernelPackages = pkgs.linuxPackages_latest;
	
	boot.extraModprobeConfig = ''
		options snd_hda_intel power_save=0
	'';

	nix = {
		settings = {
			# Build 1 derivation at a time.
			max-jobs = 1;
			cores = 0;

			# Keep 1GB free during builds and auto-clean when dropping below 512MB
			min-free = 536870912; #512MiB
			max-free = 1073741824; #1GB

			# Increase parallel http donloads
			max-substitution-jobs = 16;
			http-connections =50;

			# Ensure unnecessary flake.lock refetches
			accept-flake-config = true;
		};

		# Keep desktop responsive when a local build happens
		daemonCPUSchedPolicy = "idle";
		daemonIOSchedClass = "idle";
	};

	#services.tlp = {
  #  enable = true;
  #  settings = {
  #    CPU_SCALING_GOVERNOR_ON_AC = "performance";
  #    CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
  #    CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
  #  };
  #};
}
