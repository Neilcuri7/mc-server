{
  description = "Self-hosted Minecraft 1.20.1 Fabric Server on NixOS (Architecture 2026)";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    nix-minecraft = {
      url = "github:Infinidoge/nix-minecraft";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nix-minecraft, sops-nix, ... }@inputs:
    let
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };

      mkHost = hostName: nixpkgs.lib.nixosSystem {
        inherit system specialArgs;
        modules = [
          ./hosts/${hostName}
          ./modules/shared
          nix-minecraft.nixosModules.minecraft-servers
          sops-nix.nixosModules.sops
          { nixpkgs.overlays = [ nix-minecraft.overlay ]; }
        ];
      };
    in
    {
      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt;

      nixosConfigurations = {
        mc-server = mkHost "mc-server";
      };
    };
}
