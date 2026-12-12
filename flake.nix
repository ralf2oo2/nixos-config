{

  description = "My system configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-stable-2411.url = "github:nixos/nixpkgs/nixos-24.11";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    silentSDDM = {
      url = "github:uiriansan/SilentSDDM";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
    };

    tidal-overlay.url = "github:mitchmindtree/tidalcycles.nix";

    nvf = {
      url = "github:NotAShelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    quickshell = {
      # add ?ref=<tag> to track a tag
      url = "git+https://git.outfoxxed.me/outfoxxed/quickshell";

      # THIS IS IMPORTANT
      # Mismatched system dependencies will lead to crashes and other issues.
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mango = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs"; # this line is optional, prevents downloading two versions of nixpkgs but disables cache
    };

    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    git-hooks.url = "github:cachix/git-hooks.nix";
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-stable,
      home-manager,
      spicetify-nix,
      git-hooks,
      quickshell,
      nixpkgs-stable-2411,
      tidal-overlay,
      nvf,
      mango,
      plasma-manager,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      
      pkgs = import nixpkgs {
      inherit system;
        overlays = [
          tidal-overlay.overlays.default
        ];
        config = {
          allowUnfree = true;
        };
      };
      mylib = import ./lib/default.nix {
        inherit inputs system pkgs;
      };
    in
    {
      devShells.${system}.tidal = tidal-overlay.devShells.${system}.tidal;
      nixosConfigurations = {
        bebop = mylib.mkSystem system ./hosts/nixos/bebop/configuration.nix;
	      sadaharu = mylib.mkSystem system ./hosts/nixos/sadaharu/configuration.nix;
      };
      homeConfigurations."ralf2oo2@bebop" = mylib.mkHome system ./home-manager/home.nix;
      homeConfigurations."ralf2oo2@sadaharu" = mylib.mkHome system ./home-manager/home.nix;
    };

}
