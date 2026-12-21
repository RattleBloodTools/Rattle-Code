#!/usr/bin/env bash
# Use the exact reviewed source/archive inputs. No network required.
set -euo pipefail
if [ "$#" -ne 3 ]; then echo "usage: $0 RATTLE_SOURCE.zip RATTLE_PREBUILT.tar.zst DEST" >&2; exit 2; fi
S=$(realpath "$1"); A=$(realpath "$2"); D=$(realpath -m "$3")
check() { local expected=$1 file=$2; printf '%s  %s\n' "$expected" "$file" | sha256sum --check --status; }
check 97393bcc8c814bfc4a5fc76ed9e85f45b2120e655051cbe10e3cd2488911c599 "$S"
check 05c736b843a8db2713e532f3c047bb35ba4d3f7d05e24341dc5c36dc4b74af8d "$A"
mkdir -p "$D/compiler" "$D/source"
tar --zstd -xf "$A" -C "$D/compiler" --strip-components=1
check f33002fbf311d44a0c1d4df229dbcbed5bdb06e401a992fb12f615fdc35747e0 "$D/compiler/rattle"
root=rattle-3237c1496bb7566637d2bacf51c67d8c984d4e56
# Info-ZIP on Linux restores the symbolic links encoded in the archive.
unzip -qo "$S" "$root/rattle/library/*" -d "$D/source"
L="$D/source/$root/rattle/library"
test -L "$L/std/src/vec.rt"
test -f "$L/std/src/vec.rt"
printf 'export RATTLE_BIN=%q\nexport RATTLE_LIBRARY=%q\n' "$D/compiler/rattle" "$L"
