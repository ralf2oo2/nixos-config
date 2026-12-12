{inputs, system, pkgs, }:
let
  inherit (inputs) nixpkgs nixpkgs-stable home-manager nvf;
in{

# yoinked from https://github.com/vimjoyer/nixconf/blob/main/myLib/default.nix

  mkSystem = system: entrypoint:
    nixpkgs.lib.nixosSystem {
      specialArgs = {
        pkgs-stable = import nixpkgs-stable {
          inherit system;
          config.allowUnfree = true;
        };
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
        inherit inputs system;
      };
      modules = [
        nvf.nixosModules.default
        entrypoint
      ];
    };

  mkHome = system: config:
    home-manager.lib.homeManagerConfiguration {
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      extraSpecialArgs = {
        pkgs-stable = import nixpkgs-stable {
          inherit system;
          config.allowUnfree = true;
        };
        inherit inputs system;
      };

      modules = [
        inputs.plasma-manager.homeModules.plasma-manager
        config
      ];
    };
}