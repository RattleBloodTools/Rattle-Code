#!/bin/sh
set -eu
: "${RATTLE_BIN:?path to the pinned Rattle compiler}"
: "${RATTLE_LIBRARY:?path to the matching Rattle standard library}"
ROOT=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
# The window now shares the editor controller, find controller and command
# palette modules with the rest of the workbench. Let the canonical full-suite
# harness assemble that dependency graph, but compile and run only this group.
export RATTLE_TEST_FILTER=workbench_window
exec sh "$ROOT/tools/run-all.sh"
