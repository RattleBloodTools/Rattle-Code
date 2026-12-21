#!/usr/bin/env bash
set -euo pipefail
: "${RATTLE_BIN:?path to rattle executable}"
: "${RATTLE_LIBRARY:?path to upstream library directory}"
L=$RATTLE_LIBRARY
exec "$RATTLE_BIN" build --unproved --threads "${RATTLE_THREADS:-2}" --library-crates core,global,os,access,heap,alloc,std --crate-name check --output "$2" core="$L/core/src/lib.rt" global="$L/global/src/lib.rt",core os="$L/os/src/lib.rt",core access="$L/access/src/lib.rt",core,os heap="$L/heap/src/lib.rt",core,access,os alloc="$L/alloc/src/lib.rt",core,global std="$L/std/src/lib.rt",core,access,alloc,global,heap,os check="$1",std,core
