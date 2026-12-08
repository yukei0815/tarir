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
  version = "2.0.0-unstable-2026-12-07";
  src = fetchFromGitHub {
    owner = "manic-systems";
    repo = "tack";
    rev = "ddeb38a19587b5054a16ded40305b8984896ba2b";
    hash = "sha256-iadHF9f6yQJQZpzGoK+1jls+yaGDZ/Ob6rpDVsbbH7c=";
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
