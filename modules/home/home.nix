{ config, pkgs, lib, ... }: 

let
  dotfilesPath = "${config.home.homeDirectory}/dotfile/.config";  
  configDirs = [
		"DankMaterialShell"
		"GIMP"
		"alacritty"
		"btop"
		"cava"
		"danksearch"
		"dgop"
		"dms"
		"easyeffects"
		"fastfetch"
		"fish"
		"foot"
		"gammastep"
		"joplin-desktop"
		"kitty"
		"libreoffice"
		"mango"
		"mpv"
		"nvim"
		"obs-studio"
		"qt5ct"
		"qt6ct"
		"quickshell"
		"sunshine"
		"xdg-desktop-portal"
		"xdg-desktop-portal-wlr"
		"yazi"
		"ytdlp-gui"
		#"niri"
    ];

	loupe = "org.gnome.Loupe.desktop";
	imageTypes = [
		"image/jpeg" 
		"image/png" 
		"image/gif" 
		"image/webp"
    "image/bmp" 
		"image/tiff" 
		"image/svg+xml" 
		"image/avif"
    "image/heic" 
		"image/jxl"
  ];
	
	firefox = "firefox.desktop";
	webBrowser = [
	"x-scheme-handler/http"
	"x-scheme-handler/https"
	"text/html"
	];

	mpv = "mpv.desktop";
	videoPlayer = [
		"video/mp4"
		"video/matroska"
	];
	
	yazi = "yazi.desktop";
	fileManager = ["inode/directory"];

	apps = {
		"${yazi}" = fileManager;
		"${mpv}" = videoPlayer;
		"${loupe}" = imageTypes;
		"${firefox}" = webBrowser;
	};

 in
  {
		imports = [ 
			./default.nix
		];

    xdg.configFile = builtins.listToAttrs (map (dir: {
      name = dir;
      value = {
        source = config.lib.file.mkOutOfStoreSymlink "${dotfilesPath}/${dir}";
			};
		}) configDirs);
 	
		xdg.userDirs = {
			enable = true;
			createDirectories = true;

			pictures = "${config.home.homeDirectory}/pictures/Pictures";
			#public = null;
			templates = null;
			music = null;
			#publicShare = null;
			videos = "${config.home.homeDirectory}/videos/Videos";

			extraConfig = {
				XDG_SCREENSHOTS_DIR = "${config.home.homeDirectory}/pictures/Pictures/Screenshots";
			};
		};
	
		xdg.mimeApps = {
			enable = true;
			defaultApplications = lib.concatMapAttrs (
				desktop: mimes: lib.genAttrs mimes (_: desktop)
			) apps;
				
		}; 

		home.sessionVariables = {
			PAGER = "moor";
			MANPAGER = "bat -p -lman";
			BAT_PAGER = "moor";
			MOOR = "--style=catppuccin-mocha --statusbar=bold";
		};
}
