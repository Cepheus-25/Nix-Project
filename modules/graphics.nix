  { config, pkgs, ... }:

{
#This is for all the graphics
services.xserver.videoDrivers = [ "modesetting" ];
virtualisation.kvmgt.enable = true;

hardware={
        enableRedistributableFirmware = true;
        graphics={
                enable = true;
                extraPackages = with pkgs; [ intel-vaapi-driver ];
                };
        };
boot.kernelParams = [ "i915.enable_guc=3" ];

#This is for preventing overheating the cpu. 
services.thermald.enable = true;
}
