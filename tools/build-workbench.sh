#!/bin/sh
set -eu
: "${RATTLE_BIN:?path to the pinned Rattle compiler}"
: "${RATTLE_LIBRARY:?path to the matching Rattle standard library}"
ROOT=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
OUT=${OUT:-$ROOT/build/rattle-code}
L=$RATTLE_LIBRARY
mkdir -p "$(dirname "$OUT")"
WORK=$(mktemp -d "${TMPDIR:-/tmp}/rattle-code-build.XXXXXX")
trap 'rm -rf "$WORK"' 0 HUP INT TERM
cp -R "$ROOT/src/." "$WORK/"
# Keep src/main.rt as the human-readable entry point while compiling against the
# complete module graph, including modules reachable only through workbench_window.
{
  cat "$ROOT/src/lib.rt"
  printf '\n'
  sed -n '/^fn main()/,$p' "$ROOT/src/main.rt"
} > "$WORK/code.rt"
"$RATTLE_BIN" build --unproved --threads "${RATTLE_THREADS:-2}" \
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
  "rattle_code=$WORK/code.rt,std,core"
