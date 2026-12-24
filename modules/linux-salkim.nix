{ tarirpkgs }:
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.tarir.linux-salkim;
in
{
  options.tarir.linux-salkim = {
    enable = lib.mkEnableOption "the linux-salkim kernel";

    package = lib.mkOption {
      type = lib.types.package;
      default =
        tarirpkgs.${pkgs.stdenv.hostPlatform.system}.linux-salkim-latest
          or (throw "tarir.linux-salkim: set tarir.linux-salkim.package");
      defaultText = lib.literalExpression "tarir.packages.\${pkgs.stdenv.hostPlatform.system}.linux-salkim-latest";
      description = "The linux-salkim kernel to use.";
    };
  };

  config = lib.mkIf cfg.enable {
    boot.kernelPackages = pkgs.linuxPackagesFor cfg.package;
  };
}
