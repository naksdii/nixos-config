{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    pineconemc.url = "github:naksdii/PineconeMC";
    pineconemc.inputs.nixpkgs.follows = "nixpkgs";
    grub-theme.url = "github:naksdii/grub-theme";
    grub-theme.inputs.nixpkgs.follows = "nixpkgs";
    nix-snapd.url = "github:nix-community/nix-snapd";
    nix-snapd.inputs.nixpkgs.follows = "nixpkgs";
  };
  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      spicetify-nix,
      pineconemc,
      grub-theme,
      nix-snapd,
      ...
    }@inputs:
    {
      nixosConfigurations = {
        nixos = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./configuration.nix
            ./environment.nix
            ./hardware-configuration.nix
            ./services.nix
            nix-snapd.nixosModules.default
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                users.naksdii = import ./home.nix;
                extraSpecialArgs = { inherit inputs self; };
              };
              nixpkgs = {
                overlays = [
                  pineconemc.overlays.default
                  grub-theme.overlays.default
                ];
              };
            }
          ];
        };
      };
    };
}
