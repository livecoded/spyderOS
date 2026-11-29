{ config, pkgs, ...}:

{
	imports = [
		./apps.nix
		./theme.nix
		./nvim.nix
		./programs.nix
		./python.nix
		./services.nix
	];
}
