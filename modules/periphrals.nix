{ config, pkgs, ... }:
{
#This is for keyboard hardware.
hardware.nitrokey.enable = true;
hardware.keyboard.qmk.enable = true;

#This is for the keyboard layout setting
services.xserver.xkb = {
  layout = "us,ru";
  variant = "workman,";
  options = "grp:win_space_toggle";
};

#This is for the touchpad
services.libinput.enable = true;

#This is for Printing 
services.printing ={
        enable = true;
        drivers = with pkgs; [
                cups-filters cups-browsed ];
};
services.avahi = {
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
};
#To connect printers with usb
services.ipp-usb.enable = true;
}
