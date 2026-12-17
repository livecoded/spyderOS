{ config, pkgs, libs, ... }:

{
	programs.neovim = {
		enable = true;
		defaultEditor = true;
		viAlias = true;
		vimAlias = true;

		extraPackages = with pkgs; [
			ansible-language-server
			ansible-lint
			clang-tools
			cmake-language-server
			fd
			lua-language-server
			pyright
			rust-analyzer
			stylua
			vscode-langservers-extracted
			yaml-language-server
			yamllint
		];
		sideloadInitLua = true;
	};
}
