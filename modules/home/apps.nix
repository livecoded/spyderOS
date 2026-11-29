{ config, pkgs, inputs, ... }: 
	let 
		unstable = import inputs.nixpkgs-unstable {
			system = pkgs.stdenv.hostPlatform.system;
			config.allowUnfree = true;
		};
	
	in
{
  home.packages = with pkgs; [
		(unstable.vivaldi.override {
			proprietaryCodecs = true;
			enableWidevine = true;
			commandLineArgs = lib.concatStringsSep " " [
				"--disable-features=AudioFocusEnhancement,AudioFocusDuckFlash"
				"--ozone-platform=wayland"
        "--enable-wayland-ime=true"
        "--ignore-gpu-blocklist"
        "--enable-gpu-rasterization"
        "--enable-zero-copy"
        "--enable-features=WaylandWindowDecorations,AcceleratedVideoDecodeLinuxGL,AcceleratedVideoDecodeLinuxZeroCopyGL,VaapiIgnoreDriverChecks,TouchpadOverscrollHistoryNavigation,OverscrollHistoryNavigation"
      ];
		})
		adwaita-qt
		adwaita-qt6
		alacritty
		btop
		cava 
		cliphist
		dconf
    foot
		(pkgs.haruna.override {
			yt-dlp = null;
		})
		glib
		inkscape
		kdePackages.breeze
		kdePackages.breeze-gtk
		kdePackages.dolphin
		kdePackages.qt6ct
		kdePackages.qqc2-desktop-style
		keepassxc
		kitty 
    libreoffice-fresh
		libsForQt5.qt5ct
		loupe
		moor
   	nautilus
		playerctl
		qalculate-qt
		remmina
		scrcpy
		shotcut
		transmission_4-gtk
		vlc
		unstable.vscode
		wineWow64Packages.stable
		winetricks
		yazi
  ];

}
