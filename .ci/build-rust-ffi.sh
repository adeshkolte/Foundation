#! /bin/sh

# Run `cargo build --release` on all Rust projects.
set -eu
. "$(dirname "$0")/lib.sh"

CARGO_TOML_FILES=$(find_files_or_die "Cargo.toml" "Rust manifests")
for f in $CARGO_TOML_FILES; do cargo build --manifest-path "$f" --release; done
