{ config, pkgs, inputs, ... }:

{
  programs.dux-shell = {
    enable = true;

    systemd = {
      enable = true;
      restartIfChanged = true;
    };
  };
	
	services.displayManager.dux-greeter = {
		enable = true;
		compositor.name = "mangowc";
		configHome = "/home/${config.spyderos.user.name}";
	};
	
	users.users.greeter = {
			extraGroups = [ "video" ];
	};

	systemd.services.greetd.environment = {
		XCURSOR_THEME = "Bibata-Modern-Ice";
		XCURSOR_SIZE = "16";
		XCURSOR_PATH = "/run/current-system/sw/share/icons";
	};
	
}
