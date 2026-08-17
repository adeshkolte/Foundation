#! /bin/sh

# Run `saw` on all `all.saw` files.
set -eu
. "$(dirname "$0")/lib.sh"

export SAW_SOLVER_CACHE_PATH=${SAW_SOLVER_CACHE_PATH:=$(pwd)/saw-cache}
SAWFILES=$(find_files_or_die "all.saw" "top-level SAW files")

# Every file is run, so that one failing proof does not hide the state
# of the others, and every failure is reported in the summary below.
failures=""
for f in $SAWFILES; do
    echo "Running $f"
    status=0
    saw "$f" || status=$?
    if [ "$status" -ne 0 ]; then
        echo "error: 'saw $f' exited with status $status" >&2
        failures="$failures $f"
    fi
done

[ -z "$failures" ] || die "saw failed for:$failures"
