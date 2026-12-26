#!/usr/bin/env bash
# Check, test and build build/smooth, then put the program into dist/ and the window probe into
# dist-probe/. Windows only (Git Bash).
# SMOOTH_BUILD (for example niri.3) is shown after the version number.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT/build/smooth"

# Outside the clone, so that it survives prepare.sh --force and can be cached.
export CARGO_TARGET_DIR="${CARGO_TARGET_DIR:-../../target}"
export RUSTFLAGS="${RUSTFLAGS:--Dwarnings}"

cargo fmt --all --check
cargo clippy --workspace --all-targets --locked --keep-going
cargo test --workspace --locked
cargo build --release --locked -p smooth-shell
cargo build --release --locked -p smooth-platform --example hideprobe

exe="$CARGO_TARGET_DIR/release/smooth.exe"
version="$(sed -n 's/^version = "\(.*\)"\r*$/\1/p' Cargo.toml | head -n 1)"
want="Smooth $version-${SMOOTH_BUILD:-niri.dev}"
got="$("$exe" --version | tr -d '\r')"
if [ "$got" != "$want" ]; then
  echo "The program says '$got', expected '$want'." >&2
  exit 1
fi

mkdir -p "$ROOT/dist"
cp "$exe" "$ROOT/dist/smooth.exe"
(cd "$ROOT/dist" && sha256sum smooth.exe > smooth.exe.sha256)
# Apart from dist/, so that it is not taken for part of the program.
mkdir -p "$ROOT/dist-probe"
cp "$CARGO_TARGET_DIR/release/examples/hideprobe.exe" "$ROOT/dist-probe/hideprobe.exe"
echo "Built $got"
