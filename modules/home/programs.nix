{config, pkgs, ...}:

{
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

	programs.obs-studio = {
		enable = true;
		plugins = with pkgs.obs-studio-plugins; [
			obs-pipewire-audio-capture
			wlrobs
			obs-backgroundremoval
		];
	};
	
	programs.chromium = {
		enable = true;
		commandLineArgs = [
			"--disable-features=AudioFocusEnhancement,AudioFocusDuckFlash"
			"--ozone-platform-hint=auto"
		
			"--ignore-gpu-blocklist" 
			"--enable-gpu-rasterization" 
			"--enable-zero-copy"

			"--enable-features=AcceleratedVideoDecodeLinuxGL,AcceleratedVideoDecodeLinuxZeroCopyGL,VaapiVideoDecoder,VaapiIgnoreDriverChecks,QuickIntensiveWakeUpThrottlingAfterLoading"
		];
	};

	programs.firefox = {
		enable = true;
		#nativeMessagingHosts.packages = [ ];
	};

	programs.bat = {
		enable = true;
		config = {
			style = "plain";
			theme = "Catppuccin Mocha";
			color = "always";
		};
	};

}
