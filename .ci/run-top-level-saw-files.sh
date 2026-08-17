#! /bin/sh

# Run `saw` on all `all.saw` files.
set -e
export SAW_SOLVER_CACHE_PATH=${SAW_SOLVER_CACHE_PATH:=$(pwd)/saw-cache}
find . -name "all.saw" | while IFS= read -r f; do
  saw "$f"
done
