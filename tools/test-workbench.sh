#!/bin/sh
set -eu
: "${RATTLE_BIN:?path to the pinned Rattle compiler}"
: "${RATTLE_LIBRARY:?path to the matching Rattle standard library}"
ROOT=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
WORK=$(mktemp -d "${TMPDIR:-/tmp}/rattle-workbench-tests.XXXXXX")
trap 'rm -rf "$WORK"' EXIT
L=$RATTLE_LIBRARY

for module in split_view workbench_layout theme_kind korean_tables korean unicode_tables unicode_base filters fuzzy_scorer; do
  cp "$ROOT/src/$module.rt" "$WORK/$module.rt"
done
cp "$ROOT/src/workbench_window.rt" "$WORK/workbench_window.rt"
{
  printf '\nmod tests {\n'
  cat "$ROOT/tests/workbench_window.rt"
  printf '\n}\npub fn run_checks() { tests::run(); }\n'
} >> "$WORK/workbench_window.rt"
cat > "$WORK/main.rt" << 'EOF'
#![dialect(Rust)]
mod split_view;
mod workbench_layout;
mod theme_kind;
mod korean_tables;
mod korean;
mod unicode_tables;
mod unicode_base;
mod filters;
mod fuzzy_scorer;
mod workbench_window;

fn main() {
    workbench_window::run_checks();
    println!("PASS workbench_window");
}
EOF

"$RATTLE_BIN" build --unproved --threads "${RATTLE_THREADS:-2}" \
  --library-crates core,global,os,access,heap,alloc,std \
  --crate-name workbench_tests \
  --output "$WORK/workbench-tests" \
  "core=$L/core/src/lib.rt" \
  "global=$L/global/src/lib.rt,core" \
  "os=$L/os/src/lib.rt,core" \
  "access=$L/access/src/lib.rt,core,os" \
  "heap=$L/heap/src/lib.rt,core,access,os" \
  "alloc=$L/alloc/src/lib.rt,core,global" \
  "std=$L/std/src/lib.rt,core,access,alloc,global,heap,os" \
  "workbench_tests=$WORK/main.rt,std,core"
"$WORK/workbench-tests"
