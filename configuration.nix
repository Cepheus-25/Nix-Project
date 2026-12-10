# This is your system's configuration file.
# Use this to configure your system environment (it replaces /etc/nixos/configuration.nix)
{
  inputs,
  lib,
  config,
  pkgs,
  ...
}:
{
  # You can import other NixOS modules here
  imports = [
    ./hardware-configuration.nix
    ./modules/audio.nix
    ./modules/battery.nix
    ./modules/boot.nix
    ./modules/periphrals.nix
    ./modules/wireless-stuff.nix
    ./modules/graphics.nix
    ./disko.nix
    # Import your generated (nixos-generate-config) hardware configuration
  ];

  nixpkgs = {
    # Configure your nixpkgs instance
    config = {
      allowUnfree = true;
    };
  };
  nix = {
    settings = {
      # Enable flakes and new 'nix' command
      experimental-features = ["nix-command" "flakes"];
    };
    channel.enable = false;
  };
  networking.hostName = "Andromeda"; 
  users.users = {
    Leo
        ={
      initialPassword = "2222";
      isNormalUser = true;
      home = "/home/Leo";
      extraGroups = ["wheel" "networkmanager" "docker"];
    };
    Pheonix
        ={
        initialPassword = "2222";
      isNormalUser = true;
      home = "/home/Pheonix";
      extraGroups = ["networkmanager" "docker"];
    };
};
  environment.systemPackages = [
  pkgs.sbctl
  pkgss.git
];
  services.displayManager.sddm ={
  enable = true;
  wayland.enable = true;
  };
  programs.hyprland.withUWSM = true;

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  system.stateVersion = "26.11";
}

