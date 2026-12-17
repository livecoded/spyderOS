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
		glib
		inkscape
		kdePackages.breeze
		kdePackages.breeze-gtk
		kdePackages.dolphin
		kdePackages.qqc2-desktop-style
		kdePackages.qt6ct
		keepassxc
		kitty 
		libsForQt5.qt5ct
		loupe
		moor
		mpv
		playerctl
		qalculate-qt
		remmina
		scrcpy
		shotcut
		transmission_4-gtk
		unstable.vscode
		vlc
		wineWow64Packages.stable
		winetricks
		yazi
   	nautilus
    foot
    libreoffice
  ];

}
