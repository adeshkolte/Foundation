#! /bin/sh

# Run `cargo saw-build` on all Rust projects.
set -eu
. "$(dirname "$0")/lib.sh"

CARGO_TOML_FILES=$(find_files_or_die "Cargo.toml" "Rust manifests")
for f in $CARGO_TOML_FILES; do cargo saw-build --manifest-path "$f" --release; done

# Rename mir json files and move them next to associated `Cargo.toml`.
MIR_FILES=$(find_files_or_die "*.linked-mir.json" "MIR artifacts")
for m in $MIR_FILES; do
    destination="$(dirname "$m")/../../../../linked-mir.json"
    mv "$m" "$destination" ||
        die "could not move MIR artifact '$m' to '$destination'"
done

# Each crate with SAW proofs must now have a `linked-mir.json` beside
# its `Cargo.toml`. Checking here reports a mislaid artifact against the
# step that produced it, rather than as a missing file much later in the
# pipeline.
SAW_PY_FILES=$(find_files_or_die "saw.py" "SAW proof scripts")
for p in $SAW_PY_FILES; do
    crate_directory=$(dirname "$(dirname "$p")")
    [ -f "$crate_directory/linked-mir.json" ] ||
        die "no 'linked-mir.json' beside '$crate_directory/Cargo.toml' for proofs in '$p'"
done
