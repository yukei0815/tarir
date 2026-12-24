{
  inputs.nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
  outputs =
    { self, nixpkgs, ... }:
    let
      lib = nixpkgs.lib;
      allPkgs = fn: lib.genAttrs lib.systems.flakeExposed (system: fn nixpkgs.legacyPackages.${system});
    in
    {
      packages = allPkgs (pkgs: import ./packages.nix { inherit pkgs; });
      overlays.default = import ./overlay.nix;
      nixosModules = import ./modules.nix {
        tarirpkgsBySystem = self.packages;
      };
    };
}
