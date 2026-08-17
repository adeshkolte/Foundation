import glob
import os
import sys

import cryptol

# Create a list of all `.cry` files.
cryptol_files = sorted(glob.glob(r"**/*.cry", recursive=True))

# An empty file list means the working directory is not a checkout of
# this repository; reporting success here would claim assurance that was
# never established.
if not cryptol_files:
    print(f"error: no `.cry` files found under {os.getcwd()!r}", file=sys.stderr)
    sys.exit(1)

# Connect to `cryptol-remote-api`.
try:
    c = cryptol.connect()
except Exception as e:
    print(f"error: could not connect to `cryptol-remote-api`: {e}", file=sys.stderr)
    sys.exit(1)

# Attempt to load all `.cry` files. Every file is loaded, so that one
# broken file does not hide the state of the others, and every failure
# is reported in the summary below.
failures = []
for f in cryptol_files:
    print(f"Loading {f}")
    try:
        c.load_file(f).result()
    except Exception as e:
        print(f"error: could not load {f}: {e}", file=sys.stderr)
        failures.append(f)

if failures:
    print(f"error: {len(failures)} of {len(cryptol_files)} `.cry` files failed to load:",
          file=sys.stderr)
    for f in failures:
        print(f"  {f}", file=sys.stderr)
    sys.exit(1)

print(f"Loaded {len(cryptol_files)} `.cry` files")
