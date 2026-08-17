#! /bin/sh

# Run all `saw.py` files in virtual environment for SAW Remote API.
set -eu
. "$(dirname "$0")/lib.sh"

export SAW_SOLVER_CACHE_PATH=${SAW_SOLVER_CACHE_PATH:=$(pwd)/saw-cache}
export VENV_SAW=${VENV_SAW:=/opt/venv/saw-remote-api}
[ -x "$VENV_SAW/bin/python3" ] ||
    die "no SAW Remote API interpreter at '$VENV_SAW/bin/python3'"

SAWFILES=$(find_files_or_die "saw.py" "SAW proof scripts")

# When the proofs talk to a server, wait for it to accept connections.
# Without this, a server that is slow to start or that died on startup
# shows up as a connection error in every proof script instead of as a
# single, obvious failure.
if [ -n "${SAW_SERVER_URL:-}" ] && command -v curl > /dev/null; then
    attempts=30
    until curl --silent --output /dev/null "$SAW_SERVER_URL"; do
        attempts=$((attempts - 1))
        [ "$attempts" -gt 0 ] ||
            die "'$SAW_SERVER_URL' did not accept connections; is 'saw-remote-api' running?"
        sleep 1
    done
fi

# Every file is run, so that one failing proof does not hide the state
# of the others, and every failure is reported in the summary below.
failures=""
for f in $SAWFILES; do
    echo "Running $f"
    status=0
    "$VENV_SAW/bin/python3" "$f" || status=$?
    if [ "$status" -ne 0 ]; then
        echo "error: '$f' exited with status $status" >&2
        failures="$failures $f"
    fi
done

[ -z "$failures" ] || die "SAW proofs failed for:$failures"
