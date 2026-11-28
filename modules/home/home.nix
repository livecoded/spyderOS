{ config, pkgs, lib, ... }: 

let
  dotfilesPath = "${config.home.homeDirectory}/dotfile/.config";  
  configDirs = [
		#"niri"
		"mango"
		"kitty"
		"nvim"
		"alacritty"
		"quickshell"
		"DankMaterialShell"
		"dms"
		"danksearch"
		"dgop"
		"btop"
		"cava"
		"easyeffects"
		"fastfetch"
		"fish"
		"foot"
		"gammastep"
		"GIMP"
		"joplin-desktop"
		"libreoffice"
		"mpv"
		"obs-studio"
		"qt6ct"
		"qt5ct"
		"sunshine"
		"xdg-desktop-portal"
		"xdg-desktop-portal-wlr"
		"yazi"
		"ytdlp-gui"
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
	];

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
			defaultApplications = 
				(lib.genAttrs imageTypes (_: loupe)) //
				(lib.genAttrs webBrowser (_: firefox)) //
				(lib.genAttrs videoPlayer (_:mpv));
		}; 

  	programs.zsh = {
    	enable = true;
    	enableCompletion = true;
    	syntaxHighlighting.enable = true;
    	shellAliases = {
      	spybuild = "nh os build";
      	spyupdate = "nh os switch";
				cd = "z";
			};

			initContent = ''
				bindkey -v '^?' backward-delete-char
      	bindkey -v '^H' backward-delete-char
				if [[ -o interactive && -z "$FASTFETCH_SHOWN" ]]; then
					export FASTFETCH_SHOWN=1
					fastfetch
				fi
			'';
  	};
		
		programs.starship = {
    	enable = true;
    	enableZshIntegration = true;
    	
			settings = {
				python = {
      		symbol = " ";
      		detect_extensions = [ "py" ];
      		detect_files = [ ".python-version" "pyproject.toml" "requirements.txt" ];
				};
				format = "[╭─](bold bright-black)$directory$git_branch$python$nix_shell\n[╰─](bold bright-black)$character";	
    		right_format = "$cmd_duration";
				cmd_duration = {
					min_time = 300;
					format = " [$duration](bold yellow) ";
					style = "bold yellow";
				};
			};
		};

		programs.direnv = {
			enable = true;
			enableZshIntegration = true;
			nix-direnv.enable = true;
		};
	
		programs.zoxide = {
			enable = true;
			enableZshIntegration = true;
		};
  	
		programs.fastfetch.enable = true;

		programs.home-manager.enable = true;
		
		home.sessionVariables = {
			PAGER = "moor";
		};

  	#home.username = "${osConfig.spyderos.user.name}";
  	#home.homeDirectory = "/home/spyx";
}
