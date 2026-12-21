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
  version = "2.0.0-unstable-2026-12-20";
  src = fetchFromGitHub {
    owner = "manic-systems";
    repo = "tack";
    rev = "9c920dc8906f9601065ee43f28672a4c16635b70";
    hash = "sha256-U/CPLXRS5vsNLKGJz1OxwtF5lL1FtoL8Z7S4/agvSRU=";
  };

  __structuredAttrs = true;

  cargoHash = "sha256-LThQnSegduVYgEZABbjaCJiZCY87+5mlBxV22YmiPoc=";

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
