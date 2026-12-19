{config, ... }: 

{
	services.easyeffects = { 
		enable = true;
	};

	services.gammastep = {
		enable = true;
		provider = "manual";
		latitude = 0.0;
		longitude = 0.0;
		temperature = {
			day = 6650;
			night = 6800;
		};
		settings = {
			general = {
				gamma = "0.92:0.80:0.92";
				brightness = 1.0;
				fade = 0;
				adjustment-method = "wayland";
			};
		};
	};
}
