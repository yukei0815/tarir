{
  pkgs ? null,
  system ? builtins.currentSystem,
}:
if pkgs == null then (import ./util.nix).bySystem.${system} else import ./packages.nix { inherit pkgs; }
