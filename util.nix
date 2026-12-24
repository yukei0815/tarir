{
  importDir =
    f: dir:
    builtins.listToAttrs (
      map (file: {
        name =
          let
            m = builtins.match "(.*)\\.nix" file;
          in
          if m == null then file else builtins.head m;
        value = f (dir + "/${file}");
      }) (builtins.attrNames (builtins.readDir dir))
    );

  # system -> package attrset built with the pinned nixpkgs in flake.lock
  bySystem =
    let
      lock = (builtins.fromJSON (builtins.readFile ./flake.lock)).nodes.nixpkgs.locked;
      nixpkgs = builtins.fetchTarball {
        inherit (lock) url;
        sha256 = lock.narHash;
      };
      lib = import (nixpkgs + "/lib");
    in
    lib.genAttrs lib.systems.flakeExposed (
      system: import ./packages.nix { pkgs = import nixpkgs { inherit system; }; }
    );
}
