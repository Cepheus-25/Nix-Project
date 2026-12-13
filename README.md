# Nix-Project
This is my own nixos-config

These are steps on how to make it easier 
Do changes to disko.nix after lsblk stuff

Then do, 
sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- --mode destroy,format,mount --flake .#Andromeda

To verify the formatting, 
mount | grep /mnt

To generate a nixos hardware file
nixos-generate-config --no-filesystems --root /mnt

Copy the files

Install
sudo nixos-install --flake .#Andromeda
reboot
