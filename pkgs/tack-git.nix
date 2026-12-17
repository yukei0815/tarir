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
  version = "2.0.0-unstable-2026-12-17";
  src = fetchFromGitHub {
    owner = "manic-systems";
    repo = "tack";
    rev = "c1b75483b4dee11764b2e0afbd356c433926ce61";
    hash = "sha256-0/hW7AIoKrs6n0FARvUkYEjOtp2aiK3hzg6ONbPn66k=";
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
