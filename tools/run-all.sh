#!/bin/sh
set -eu
P=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
D=$(mktemp -d "${TMPDIR:-/tmp}/rattle-all.XXXXXX")
trap 'rm -rf "$D"' 0 HUP INT TERM
cp -R "$P/src/." "$D/"
NESTED_LIST="$D/nested-files.list"
if [ -d "$P/tests/nested" ]; then
    find "$P/tests/nested" -type f -name '*.rt' -print > "$NESTED_LIST"
    while IFS= read -r f; do
        rel=${f#"$P/tests/nested/"}
        target="$D/$rel"
        mkdir -p "$(dirname "$target")"
        printf '\n' >> "$target"
        cat "$f" >> "$target"
    done < "$NESTED_LIST"
fi
rm -f "$NESTED_LIST"
if [ -d "$P/tests/fixtures" ]; then
    cp -R "$P/tests/fixtures/." "$D/"
fi
for f in "$P"/src/*.rt; do
    m=$(basename "$f" .rt)
    [ "$m" != lib ] || continue
    cp "$f" "$D/$m.rt"
    if [ -f "$P/tests/$m.rt" ]; then
        {
            printf 'mod tests {\n'
            cat "$P/tests/$m.rt"
            printf '}\npub fn run_checks() { tests::run(); }\n'
        } >> "$D/$m.rt"
    fi
done
{
    cat "$P/src/lib.rt"
    printf 'fn main() {\n'
    for f in "$P"/tests/*.rt; do
        m=$(basename "$f" .rt)
        if [ -n "${RATTLE_TEST_FILTER:-}" ] && [ "$m" != "$RATTLE_TEST_FILTER" ]; then
            continue
        fi
        if [ "${RATTLE_TEST_PROGRESS:-0}" = 1 ]; then
            printf '    println!("RUN %s");\n' "$m"
        fi
        printf '    %s::run_checks(); println!("PASS %s");\n' "$m" "$m"
    done
    printf '}\n'
} > "$D/main.rt"
/usr/bin/time -f 'compiler: seconds=%e peak_RSS_KiB=%M' "$P/tools/compile.sh" "$D/main.rt" "$D/check"
/usr/bin/time -f 'test process: seconds=%e peak_RSS_KiB=%M' "$D/check"