{ config, pkgs, ... }:
{  
  home.stateVersion = "26.11";

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

home.packages =[
    pkgs.vivaldi
    pkgs.vivaldi-ffmpeg-codecs
    pkgs.kitty
    pkgs.kdePackages.dolphin
    pkgs.ranger
];
  qt.enable = true;
  programs.nixvim.enable = true;
services ={
        kdeconnect={
                enable = true;
                package = pkgs.kdePackages.kdeconnect-kde;
                indicator = false;
        };
        clipse={
                enable = true;
                package = pkgs.clipse;
	};
        hyprpolkitagent={
                enable = true;
                package = pkgs.hyprpolkitagent;
        };
        wl-clip-persist = {
                enable = true;
                package = pkgs.wl-clip-persist;
	};
        mako ={
                enable = true;
                package = pkgs.mako;
	};
};

programs ={
	waybar={
                enable = true;
                package = pkgs.waybar;
	};
	obs-studio={
                enable = true;
                package = pkgs.obs-studio;
	};
};
}
