{
  disko.devices.disk ={
        SSD = {
                type = "disk";
                device = "/dev/nvme0n1";
                content = {
                        type = "gpt";
                        partitions = {
                                ESP = {
                                        size = "512M";
                                        type = "EF00";
                                        content = {
                                                type = "filesystem";
                                                format = "vfat";
                                                mountpoint = "/boot";
                                                mountOptions = [ "umask=0077" ];
                                                  };
                                      };
                                luks = {
                                        size = "100%";
                                        content = {
                                        type = "luks";
                                        name = "crypted";
                # disable settings.keyFile if you want to use interactive password entry
                #passwordFile = "/tmp/secret.key"; # Interactive
                                        settings = {
                                                allowDiscards = true;
                                                keyFile = "/tmp/secret.key";
                                                   };
                                        additionalKeyFiles = [ "/tmp/additionalSecret.key" ];
                                                content = {
                                                        type = "btrfs";
                                                        extraArgs = [ "-f" ];
                                                        subvolumes = {
                                                                "/root" = {
                                                                        mountpoint = "/";
                                                                        mountOptions =[ "compress=zstd" "noatime" ];
                                                                          };
                                                                "/home" = {
                                                                        mountpoint = "/home";
                                                                        mountOptions = [ "compress=zstd" "noatime" ];
                                                                          };
                                                                "/nix" = {
                                                                        mountpoint = "/nix";
                                                                        mountOptions = [ "compress=zstd"  "noatime"];
                                                                         };
                                                                     };
                                                         };
                                                   };
                                        };
                                    };
                        };
                };
        HDD = {
                type = "disk";
                device = "/dev/sda";
                content = {
                        type = "gpt";
                        partitions ={ 
                                luks = {
                                        size = "100%";
                                        content = {
                                                type = "luks";
                                                name = "store-crypted";
                                                settings = {
                                                keyFile = "/tmp/storage-secret.key";
                                                           };
                                                additionalKeyFiles = [ "/tmp/storage-additionalSecret.key" ];
                                                content = {
                                                        type = "btrfs";
                                                        extraArgs = [ "-f" ];
                                                        subvolumes = {
                                                                "/storage" = {
                                                                        mountpoint = "/storage";
                                                                        mountOptions = [ "compress=zstd" "noatime" ];
                                                                             };

                                                                     };
                                                          };
                                                  };
                                     };
                                  };
                        };
             };
};
}
