{
  description = "anthliu NixOS & nix-darwin Flake Configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    # Home Manager (Follows the same branch as nixpkgs for compatibility)
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-hardware.url = "github:NixOS/nixos-hardware/master";

    stylix = {
      url = "github:danth/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Tracks upstream Claude Code releases faster than nixpkgs
    claude-code = {
      url = "github:sadjow/claude-code-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Tracks upstream Codex releases independently of the system nixpkgs pin.
    codex-cli-nix = {
      url = "github:sadjow/codex-cli-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Tracks Antigravity CLI releases independently of the system nixpkgs pin.
    antigravity-nix = {
      url = "github:jacopone/antigravity-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nix-darwin,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      darwinSystem = "aarch64-darwin";
      mkHost =
        module:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs; };
          modules = [ module ];
        };
      mkDarwinHost =
        module:
        nix-darwin.lib.darwinSystem {
          specialArgs = { inherit inputs; };
          modules = [ module ];
        };
    in
    {
      nixosConfigurations = {
        ganymede = mkHost ./hosts/ganymede/default.nix;
        europa = mkHost ./hosts/europa/default.nix;
        thebe = mkHost ./hosts/thebe/default.nix;
        callisto = mkHost ./hosts/callisto/default.nix;
      };

      darwinConfigurations = {
        amalthea = mkDarwinHost ./hosts/amalthea/default.nix;
      };

      checks.${darwinSystem}.amalthea = self.darwinConfigurations.amalthea.system;

      formatter = {
        ${system} = nixpkgs.legacyPackages.${system}.nixfmt-tree;
        ${darwinSystem} = nixpkgs.legacyPackages.${darwinSystem}.nixfmt-tree;
      };
    };
}
