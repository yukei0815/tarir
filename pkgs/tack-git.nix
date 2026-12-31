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
  version = "2.0.0-unstable-2026-12-31";
  src = fetchFromGitHub {
    owner = "manic-systems";
    repo = "tack";
    rev = "2741f7199d35ac2faddd8fc74308a0e38a141655";
    hash = "sha256-mUYfI5lbwkV+JiMpxanKvu4cvsJfK4gISxoOIbumCg8=";
  };

  __structuredAttrs = true;

  cargoHash = "sha256-AXvAT/dplvVZd7RreoX50Z3+qL7eHtO+g99jaUWU3k0=";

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
