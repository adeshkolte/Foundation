#! /bin/sh

# Run `cargo saw-build` on all Rust projects.
set -e
find . -name "Cargo.toml" | while IFS= read -r f; do
  cargo saw-build --manifest-path "$f" --release
done

# Rename mir json files and move them next to associated `Cargo.toml`.
find . -name "*.linked-mir.json" -exec sh -c "mv '{}' \$(dirname '{}')/../../../../linked-mir.json" \;
