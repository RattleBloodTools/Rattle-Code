#!/bin/sh
set -eu
: "${RATTLE_BIN:?path to the pinned Rattle compiler}"
: "${RATTLE_LIBRARY:?path to the matching Rattle standard library}"
ROOT=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
OUT=${OUT:-$ROOT/build/rattle-code}
L=$RATTLE_LIBRARY
mkdir -p "$(dirname "$OUT")"
exec "$RATTLE_BIN" build --unproved --threads "${RATTLE_THREADS:-2}" \
  --library-crates core,global,os,access,heap,alloc,std \
  --crate-name rattle_code \
  --output "$OUT" \
  "core=$L/core/src/lib.rt" \
  "global=$L/global/src/lib.rt,core" \
  "os=$L/os/src/lib.rt,core" \
  "access=$L/access/src/lib.rt,core,os" \
  "heap=$L/heap/src/lib.rt,core,access,os" \
  "alloc=$L/alloc/src/lib.rt,core,global" \
  "std=$L/std/src/lib.rt,core,access,alloc,global,heap,os" \
  "rattle_code=$ROOT/src/main.rt,std,core"
