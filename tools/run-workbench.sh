#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
sh "$ROOT/tools/build-workbench.sh"
export RATTLE_LOGO=${RATTLE_LOGO:-$ROOT/assets/mark.rgba}
export RATTLE_ICON=${RATTLE_ICON:-$ROOT/assets/icon.rgba}
exec "$ROOT/build/rattle-code" "$@"
