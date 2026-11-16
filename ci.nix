let
  tarirpkgs = import ./default.nix { };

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
in
{
  inherit packagesToUpdate jobs packageList;

}
