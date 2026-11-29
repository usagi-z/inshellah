{
  lib,
  rustPlatform,
  installShellFiles,
  nushell,
}:
rustPlatform.buildRustPackage {
  pname = "inshellah";
  version = (lib.importTOML ../Cargo.toml).package.version;
  src = import ./src.nix lib;
  cargoLock.lockFile = ../Cargo.lock;
  nativeBuildInputs = [ installShellFiles ];
  nativeCheckInputs = [ nushell ];

  meta = {
    description = "nushell completion indexer";
    mainProgram = "inshellah";
  };
}
