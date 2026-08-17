#! /bin/sh

# Shared helpers for the scripts in this directory.
#
# These helpers exist so that a step that finds nothing to do fails
# loudly instead of reporting success: a renamed directory or an
# unexpected working directory would otherwise turn an assurance job
# into a no-op that still passes.

# Print an error message to standard error and exit non-zero.
die() {
    echo "error: $*" >&2
    exit 1
}

# Print the files matching `find . -name <pattern>`, one per line and in
# a deterministic order, and fail if there are none.
#
# Usage: find_files_or_die <pattern> <description>
find_files_or_die() {
    pattern="$1"
    description="$2"
    files=$(find . -name "$pattern" | sort)
    if [ -z "$files" ]; then
        die "no $description matching '$pattern' found under $(pwd)"
    fi
    echo "$files"
}
