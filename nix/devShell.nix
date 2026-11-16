pkgs:
pkgs.mkShell rec {
  buildInputs = with pkgs; [
    pkg-config
  ];

  packages = with pkgs; [
    rustToolchain
    cargo-binstall

    just
    just-lsp
  ];

  env = with pkgs; rec {
    LD_LIBRARY_PATH = lib.makeLibraryPath buildInputs;
    RUST_SRC_PATH = "${rustToolchain}/lib/rustlib/src/rust/library";
  };

  shellHook = ''
    export CARGO_HOME="$PWD/.cargo"
    export PATH="$CARGO_HOME/bin:$PWD/target/debug:$PATH"
  '';
}
