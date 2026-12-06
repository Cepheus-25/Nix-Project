{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    home-manager= {
                   url = "github:nix-community/home-manager";
                   inputs.nixpkgs.follows = "nixpkgs";
};
    nix-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    disko ={
        url = "github:nix-community/disko/latest";
        inputs.nixpkgs.follows = "nixpkgs";
        };
        nixvim = {
                url = "github:nix-community/nixvim";
};
   };
  outputs = inputs@{ self,  nixpkgs , disko, nix-unstable, ...}: 
{
    nixosConfigurations.Andromeda = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [ ./configuration.nix 
                 disko.nixosModules.disko];
    };
        homeConfigurations={
                Leo={
                        home-manager.lib.homeManagerConfiguration ={
                                pkgs = nixpkgs.legacyPackages.x86_64-linux;
                                extraSpecialArgs = { inherit inputs; };
                                modules = [ ./home-manager/Leo.nix ./home-manager/common.nix ];
                        };
                };
                Pheonix={
                        home-manager.lib.homeManagerConfiguration ={
                                pkgs = nixpkgs.legacyPackages.x86_64-linux;
                                extraSpecialArgs = { inherit inputs; };
                                modules = [ ./home-manager/Pheonix.nix ./home-manager/common.nix ];
                        };
                };
        };
};
}
