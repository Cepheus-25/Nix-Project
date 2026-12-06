{ config, pkgs, ... }:

{
# This is the internet stuff(Mostly wireless)
  networking.networkmanager.enable = true;
  networking.wireless.iwd.settings = {
    Network = {
      EnableIPv6 = true;
    };
    Settings = {
      AutoConnect = true;
    };
  };

# This is for bluetooth
hardware.bluetooth = {
  enable = true;
  powerOnBoot = false;
};

#This is for some Web-eId (EU stuff)
services.pcscd.enable = true;

#This is for USB
services.udisks2.enable = true;
}
