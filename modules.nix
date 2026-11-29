{
  tarirpkgsBySystem ? (import ./util.nix).bySystem,
}:
let
  util = import ./util.nix;

  wrap =
    path:
    let
      mod = import path;
    in
    if builtins.isFunction mod && builtins.functionArgs mod ? tarirpkgs then
      { config, pkgs, ... }:
      {
        _file = path;
        key = path;
        imports = [
          ./modules/overlay.nix
          (mod {
            tarirpkgs =
              if config.tarir.useSystemPkgs then pkgs else tarirpkgsBySystem.${pkgs.stdenv.hostPlatform.system};
          })
        ];
      }
    else
      path;

  modules = if builtins.pathExists ./modules then util.importDir wrap ./modules else { };
in
modules
// {
  default.imports = builtins.attrValues modules;
}
