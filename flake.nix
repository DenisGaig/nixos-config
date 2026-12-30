{
  description = "Configuration NixOS de denis - Optiplex 7050";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # Ajouté pour forgejo
    nixpkgs-stable.url = "github:NixOS/nixpkgs/0e251e2";

    microvm.url = "github:microvm-nix/microvm.nix";
    microvm.inputs.nixpkgs.follows = "nixpkgs";

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko/latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mango = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mangobar = {
      url = "github:mangowm/mangobar";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs @ {
    self,
    nixpkgs,
    nixpkgs-stable,
    microvm,
    home-manager,
    agenix,
    disko,
    ...
  }: {
    # Configuration principale de l'hôte
    nixosConfigurations.denislab = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {inherit inputs self;};
      modules = [
        microvm.nixosModules.host
        agenix.nixosModules.default
        ./modules/system
        ./hosts/homelab
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            #users.denis = import ./modules/user;
            backupFileExtension = "backup";
            extraSpecialArgs = {inherit inputs;};
          };
        }
      ];
    };

    # Configuration du nixos sur mon SSD externe dans son orico
    nixosConfigurations.orinix = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      specialArgs = {
        inherit inputs self;
      };

      modules = [
        disko.nixosModules.disko
        ./modules/system
        ./hosts/orinix
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            backupFileExtension = "backup";
            extraSpecialArgs = {inherit inputs;};
          };
        }
      ];
    };

    # Configuration pour la VM de Forgejo
    nixosConfigurations.forgejo = nixpkgs-stable.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {inherit inputs;};
      modules = [
        ./hosts/forgejo
      ];
    };

    # Configuration de la VM microvm pour CI-runner
    nixosConfigurations.ci-microvm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {inherit inputs;};
      modules = [
        # Include the microvm module
        microvm.nixosModules.microvm
        agenix.nixosModules.default
        ./hosts/ci-microvm
      ];
    };

    # Configuration pour la VM de test de Forgejo
    nixosConfigurations.forgejo-restore-test = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {inherit inputs;};
      modules = [
        ./hosts/forgejo-restore-test
      ];
    };
  };
}
