{
  description = "Hybrid 26.11 + Unstable Home Manager config";

  nixConfig = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  inputs = {
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs-stable";
    };

    nixgl = {
      url = "github:nix-community/nixGL";
      inputs.nixpkgs.follows = "nixpkgs-stable";
    };

    # Added: Noctalia pre-built Cachix branch (do NOT add nixpkgs.follows here)
    noctalia.url = "github:noctalia-dev/noctalia/cachix";
  };

  outputs =
    {
      nixpkgs-stable,
      nixpkgs-unstable,
      home-manager,
      nixgl,
      noctalia,
      ...
    }:
    let
      system = "x86_64-linux";
      pkgs-stable = nixpkgs-stable.legacyPackages.${system};
      pkgs-unstable = nixpkgs-unstable.legacyPackages.${system};
    in
    {
      homeConfigurations."laptop" = home-manager.lib.homeManagerConfiguration {
        pkgs = pkgs-stable;
        extraSpecialArgs = {
          inherit
            pkgs-stable
            pkgs-unstable
            nixgl
            noctalia
            ;
        };
        modules = [ ./home.nix ];
      };
    };
}
