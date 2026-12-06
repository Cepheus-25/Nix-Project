{ config, pkgs, ... }:
{
#This tells the cpu how hard it should push.
services.auto-cpufreq={
        enable = true;
        settings = {
                battery = {
                        governor = "powersave";
                        turbo = "never";
                          };
                charger = {
                        governor = "performance";
                        turbo = "auto";
                          };
                        };
};

#Nixos's power-management. Gives stuff like sleep and hibernate.
powerManagement={
        enable = true;
        powertop.enable = true;
};

#For laptops login & lid stuff. The lines tell that quite straight.
# one of "ignore", "poweroff", "reboot", "halt", "kexec", "suspend", "hibernate", "hybrid-sleep", "suspend-then-hibernate", "lock"
services.logind.settings.Login = {
  HandleLidSwitch = "poweroff";
  HandleLidSwitchExternalPower = "lock";
  HandleLidSwitchDocked = "ignore";
};
}
