{
  pkgs,
  lib ? pkgs.lib,
}:
lib.fix (
  self:
  let
    callPackage = pkgs.newScope (
      self
      // {
        nix-update-script = pkgs.nix-update-script.override {
          nix-update = pkgs.lixPackageSets.lix_2_96.nix-update;
        };
      }
    );
    auto = (import ./util.nix).importDir (path: callPackage path { }) ./pkgs;
    manual = import ./pkgs.nix self;
  in
  auto // manual.pkgs // manual.variants
)
