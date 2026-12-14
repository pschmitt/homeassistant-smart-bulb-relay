{
  description = "Home Assistant custom component: Smart Bulb Relay";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      forAllSystems = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    {
      # pkgs.home-assistant-custom-components.smart_bulb_relay
      overlays.default = final: prev: {
        home-assistant-custom-components = prev.home-assistant-custom-components // {
          smart_bulb_relay = final.callPackage ./nix/package.nix { };
        };
      };

      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          smart_bulb_relay = pkgs.callPackage ./nix/package.nix { };
          default = self.packages.${system}.smart_bulb_relay;
        }
      );

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt);
    };
}
