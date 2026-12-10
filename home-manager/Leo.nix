{ config, pkgs, ... }:

{
  # Home Manager needs a bit of information about you and the
  # paths it should manage.
  home.username = "Leo";
  home.homeDirectory = "/home/Leo";

  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "26.11";
  
  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
home.packages= [pkgs.proton-vpn-cli
];
wayland.windowManager.hyprland ={
	enable = true; 
	package = pkgs.hyprland;
	systemd.enable = true;
	};
services ={
        hypridle={
                enable = true;
                package = pkgs.hypridle;
        };
        hyprpaper={
                enable = true;
                package = pkgs.hyprpaper;
        };
        hyprshell={
                enable = true;
                package = pkgs.hyprshell;
        };
        hyprlauncher={
                enable = true;
                package = pkgs.hyprlauncher;
        };
        hyprscratch= {
                enable = true;
                package = pkgs.hyprscratch;
        }; 
};
programs={
        hyprlock = {
                package = pkgs.hyprlock;
                enable = true;
};
        hyprshot = {
                package = pkgs.hyprshot;
                enable = true;
};
        hyprtoolkit = {
                package = pkgs.hyprtoolkit;
                enable = true;
};
        hyprland-qt-support={
                enable = true;
                package = pkgs.hyprland-qt-support;
};
};
}
