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
  version = "2.0.0-unstable-2026-12-21";
  src = fetchFromGitHub {
    owner = "manic-systems";
    repo = "tack";
    rev = "1b6636b17927411eb72786824c9af72eccc380fc";
    hash = "sha256-t7rEsteYsjubqro0/5aRFT97Ny4NQu4LDlp8VP88oLs=";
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
