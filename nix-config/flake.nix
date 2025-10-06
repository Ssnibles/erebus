# ~/nix-config/flake.nix
{
  description = "NixOS config managed by Chezmoi";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
  };

  outputs = { self, nixpkgs, ... }:
    let
      system = "x86_64-linux";
    in {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        system = system;
        modules = [
          ./configuration.nix
          ./modules/default.nix
          ./pkgs/default.nix
        ];
      };
    };
}
