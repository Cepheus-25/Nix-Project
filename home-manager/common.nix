{ config, pkgs, ... }:
{  
imports = [
   inputs.nixvim.homeModules.nixvim
  ];
  home.username = "name";
  home.homeDirectory = "/home/name";
 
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
  wayland.windowManager.hyprland={
        package = pkgs.hyprland;
        systemd.enable = false;
        xwayland.enable = true;
};
  programs.nixvim.enable = true;
  home.pointerCursor.hyprcursor.enable = true;
homeModules.nixvim = true

services ={
        kdeconnect={
                enable = true;
                package = pkgs.kdePackages.kdeconnect-kde;
                indicator = false;
        };
        clipse={
                enable = true;
                package = pkgs.clipse;
        hyprpolkitagent={
                enable = true;
                package = pkgs.hyprpolitagent
        };
};
        wl-clip-persist = {
                enable = true;
                package = pkgs.wl-clip-persist;
};
        mako ={
                enable = true;
                package = pkgs.mako;
};
program ={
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
