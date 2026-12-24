let
  lock = (builtins.fromJSON (builtins.readFile ./flake.lock)).nodes.nixpkgs.locked;
  pkgs = import (builtins.fetchTarball {
    inherit (lock) url;
    sha256 = lock.narHash;
  }) { };
  inherit (pkgs) lib;

  tarirpkgs = import ./default.nix { inherit pkgs; };

  # Group packages into seperate actions matrix jobs
  groups = {
    eden-nightly = { inherit (tarirpkgs) eden-nightly; };
    eden-nightly-zen4-pgo = { inherit (tarirpkgs) eden-nightly-zen4-pgo; };
    exalted = { inherit (tarirpkgs) linux-salkim-latest; };
  };

  jobs = groups // {
    main = builtins.removeAttrs tarirpkgs (
      builtins.concatMap builtins.attrNames (builtins.attrValues groups)
    );
  };

  variants = builtins.attrNames (import ./pkgs.nix { }).variants;

  packagesToUpdate = builtins.filter (
    name: !(builtins.elem name variants) && tarirpkgs.${name} ? updateScript
  ) (builtins.attrNames tarirpkgs);

  # Rendered by site/templates/index.html
  packageList = map (
    name:
    let
      inherit (tarirpkgs.${name}) version meta;
    in
    {
      inherit name version;
      inherit (meta) description homepage;
      longDescription = meta.longDescription or "";
    }
  ) (builtins.attrNames tarirpkgs);

  # Rendered by site/templates/options.html
  optionList =
    let
      modules = import ./modules.nix {
        tarirpkgsBySystem.${pkgs.stdenv.hostPlatform.system} = tarirpkgs;
      };
      eval = lib.evalModules {
        modules = builtins.attrValues modules ++ [
          {
            # Allow config definitions for NixOS options not declared here
            _module.check = false;
            _module.args.pkgs = pkgs;
          }
        ];
      };
    in
    let
      # Zola's markdown doesn't know nixpkgs' {option}`foo` roles, keep just the code span
      stripRoles = lib.flip lib.pipe [
        (builtins.split "\\{[a-z]+}`")
        (lib.concatMapStrings (x: if builtins.isList x then "`" else x))
      ];
    in
    map (
      opt:
      opt
      // {
        declarations = map (
          decl: lib.removePrefix "${toString ./.}/" (toString decl)
        ) opt.declarations;
      }
      // lib.optionalAttrs (opt ? description) { description = stripRoles opt.description; }
    ) (lib.sortOn (opt: opt.name) (
      builtins.filter (opt: opt.visible != false && !opt.internal) (
        lib.optionAttrSetToDocList (removeAttrs eval.options [ "_module" ])
      )
    ));
in
{
  inherit packagesToUpdate jobs packageList optionList;

}
