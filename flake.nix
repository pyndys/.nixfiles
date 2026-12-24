{
  description = "myflake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";

    aagl = {
      url = "github:ezKEa/aagl-gtk-on-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko/latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dux-plugin-registry = {
      url = "github:duxlabs-dev/dux-plugin-registry";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    epic-games-launcher = {
      url = "github:Hy4ri/epic-games-launcher-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    fast-nix-gc = {
      url = "github:Mic92/fast-nix-gc";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    helium = {
      url = "github:amaanq/helium-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    metrolist = {
      url = "github:MetrolistGroup/Metrolist";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel";

    nixcord = {
      url = "github:4evy/nixcord";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixugen.url = "github:pyndys/nixugen";

    ragenix = {
      url = "github:yaxitech/ragenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ nixpkgs, ... }:
    let
      customOverlay = final: prev: {
        fast-nix-gc = inputs.fast-nix-gc.packages.${prev.stdenv.hostPlatform.system}.default;
        helium = inputs.helium.packages.${prev.stdenv.hostPlatform.system}.default;
        metrolist = inputs.metrolist.packages.${prev.stdenv.hostPlatform.system}.default;
      };
      mkHost =
        host:
        nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            ./hosts/${host}
            inputs.hjem.nixosModules.default
            {
              nixpkgs = {
                config.allowUnfree = true;
                overlays = [
                  customOverlay
                  inputs.nix-cachyos-kernel.overlays.pinned
                  inputs.nixugen.overlays.default
                ];
              };
            }
          ];
        };
    in
    {
      nixosConfigurations = {
        cv01 = mkHost "cv01";
        tetobook = mkHost "tetobook";
      };
    };
}
