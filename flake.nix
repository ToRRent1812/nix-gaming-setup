{
  description = "Rabbit Flake";

  inputs = {
    # System
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    # Unstable po najnowsze paczki
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    # Flatpak deklaratywny
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=v0.8.0";

    # Home Manager
    home-manager.url = "github:nix-community/home-manager/master";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # Zen Browser jako flake
    zen-browser.url = "github:0xc000022070/zen-browser-flake";
    zen-browser.inputs.nixpkgs.follows = "nixpkgs";
    zen-browser.inputs.home-manager.follows = "home-manager";

    # Własne aplikacje
    # Po zmianie kodu: nix flake update mpd-player rabbibot
    mpd-player = {
      url = "git+file:///home/rabbit/Dokumenty/Github/mpd-player-rust";
      flake = false;  # Repo nie ma jeszcze flake.nix, tylko package.nix — traktujemy je jako źródło.
    };
    rabbibot = {
      url = "git+file:///home/rabbit/Dokumenty/Github/rabbibot-rust";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, nixpkgs-unstable, nix-flatpak, zen-browser, home-manager, ... }@inputs:
    let
      system = "x86_64-linux";

      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs pkgs-unstable; };
        modules = [
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "hm-backup";
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users.rabbit = import ./home.nix;
          }
          ./configuration.nix
        ];
      };
    };
}
