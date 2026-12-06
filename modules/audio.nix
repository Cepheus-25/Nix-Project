{ config, pkgs, ... }:
{
#This is for audio hardware.
hardware.alsa.enablePersistence = true;

#This configuration is taken off pipewire
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true; # if not already enabled
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
#This is for all the ffmpeg tools
environment.systemPackages = [
  (pkgs.ffmpeg-full.override { withUnfree = true; })
];
}
