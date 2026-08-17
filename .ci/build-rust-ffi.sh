#! /bin/sh

# Run `cargo build --release` on all Rust projects.
set -e
find . -name "Cargo.toml" | while IFS= read -r f; do
  cargo build --manifest-path "$f" --release
done
