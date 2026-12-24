{ config, lib, ... }:
{
  options.tarir.overlay.enable = lib.mkEnableOption "the tarir package overlay";

  options.tarir.useSystemPkgs = lib.mkOption {
    type = lib.types.bool;
    default = config.tarir.overlay.enable;
    defaultText = lib.literalExpression "config.tarir.overlay.enable";
    description = "Make modules obtain packages from the system `pkgs` instead of tarir's locked package set.";
  };

  config = lib.mkIf config.tarir.overlay.enable {
    nixpkgs.overlays = [ (import ../overlay.nix) ];
  };
}
