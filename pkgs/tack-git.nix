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
  version = "2.0.0-unstable-2026-12-10";
  src = fetchFromGitHub {
    owner = "manic-systems";
    repo = "tack";
    rev = "9402a3b42d9638ab71c08a074e4755730ecb7a61";
    hash = "sha256-dxoyn56hF0karF5GHImcaacMRMTEgOBUMczB423ih1U=";
  };

  __structuredAttrs = true;

  cargoHash = "sha256-1Dm5jysU4VeGn+l6LA6Rq/K0w19A8lEGasC9PELlpTg=";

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
