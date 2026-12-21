#!/usr/bin/env bash
set -euo pipefail
P=$(cd -- "$(dirname -- "$0")/.." && pwd)
D=$(mktemp -d); trap 'rm -rf "$D"' EXIT
cp -R "$P/src/." "$D/"
if [ -d "$P/tests/nested" ]; then
    while IFS= read -r -d '' f; do
        rel=${f#"$P/tests/nested/"}
        printf '\n' >> "$D/$rel"
        cat "$f" >> "$D/$rel"
    done < <(find "$P/tests/nested" -type f -name '*.rt' -print0)
fi
if [ -d "$P/tests/fixtures" ]; then cp -R "$P/tests/fixtures/." "$D/"; fi
for f in "$P"/src/*.rt; do
    m=$(basename "$f" .rt); [ "$m" != lib ] || continue
    cp "$f" "$D/$m.rt"
    if [ -f "$P/tests/$m.rt" ]; then
        { echo 'mod tests {'; cat "$P/tests/$m.rt"; echo '}'; echo 'pub fn run_checks() { tests::run(); }'; } >> "$D/$m.rt"
    fi
done
{ cat "$P/src/lib.rt"; echo 'fn main() {'; for f in "$P"/tests/*.rt; do m=$(basename "$f" .rt); if [ -n "${RATTLE_TEST_FILTER:-}" ] && [ "$m" != "$RATTLE_TEST_FILTER" ]; then continue; fi; if [ "${RATTLE_TEST_PROGRESS:-0}" = 1 ]; then echo "    println!(\"RUN $m\");"; fi; echo "    $m::run_checks(); println!(\"PASS $m\");"; done; echo '}'; } > "$D/main.rt"
/usr/bin/time -f 'compiler: seconds=%e peak_RSS_KiB=%M' "$P/tools/compile.sh" "$D/main.rt" "$D/check"
/usr/bin/time -f 'test process: seconds=%e peak_RSS_KiB=%M' "$D/check"
