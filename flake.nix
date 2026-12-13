{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    home-manager= {
                   url = "github:nix-community/home-manager/release-26.11";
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
  outputs = inputs@{ self,  nixpkgs , disko, nix-unstable, home-manager, nixvim, ...}: 
{
    nixosConfigurations.Andromeda = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [ ./configuration.nix 
                 disko.nixosModules.disko
		home-manager.nixosModules.home-manager
       { home-manager
		={
		useGlobalPkgs = true; 
		useUserPackages = false; 
		extraSpecialArgs = {inherit inputs;};
		sharedModules =  [./home-manager/common.nix nixvim.homeModules.nixvim];
		users={
               		Leo.imports = [ ./home-manager/Leo.nix];
               		Pheonix.imports = [ ./home-manager/Pheonix.nix ];
                        };
                };
        }
];
};
};
}
