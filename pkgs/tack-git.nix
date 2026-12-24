{
  lib,
  rustPlatform,
  fetchFromGitHub,
  nix-update-script,
  pkg-config,
  zstd,
}:
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "tack";
  version = "2.0.0-unstable-2026-12-24";
  src = fetchFromGitHub {
    owner = "manic-systems";
    repo = "tack";
    rev = "1e4e4decf0a7ce63eaa5987d8d742f1f25155f05";
    hash = "sha256-+gQDWkl4fR7eLwWRKIixNNaC0oUysghLT9Qp5DIqyHk=";
  };

  __structuredAttrs = true;

  cargoHash = "sha256-WfHyvhv4b+Tt528Sgh2knnVwJEBkmexAQBS5EnMDJK8=";

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ zstd ];

  prePatch = ''
    rm .cargo/config.toml
  '';

  doInstallCheck = true;

  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };

  meta = {
    homepage = "https://github.com/manic-systems/tack";
    description = "flake-like toml nix pins, lazily fetched and transformed";
    mainProgram = "tack";
    license = lib.licenses.eupl12;
    maintainers = [
      { name = "yukei"; }
    ];
  };
})
