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
  version = "2.0.0-unstable-2026-12-03";
  src = fetchFromGitHub {
    owner = "manic-systems";
    repo = "tack";
    rev = "c13fa67a332494eb085c39b284a0766383fd6064";
    hash = "sha256-b4cnnIxID/tmXyRJsAecDzMNky9jHiXsN7rNgAJ8Vg0=";
  };

  __structuredAttrs = true;

  cargoHash = "sha256-J12R/yWOLCA/fMe5hFWXIKeRypunRmNp7UxZ5Z06AFs=";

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
