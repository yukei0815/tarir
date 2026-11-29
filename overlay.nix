final: prev: import ./packages.nix { pkgs = final; inherit (prev) lib; }
