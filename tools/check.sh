#!/bin/bash
# tools/check.sh FILE.ly ...   -- compile each file into a scratch dir, report PASS / WARN / FAIL.
# Exit status 1 if any file fails.  Report also written to build/check-report.txt.
LILYPOND=${LILYPOND:-lilypond}
ROOT=$(cd "$(dirname "$0")/.." && pwd)
TMP=$(mktemp -d)
mkdir -p "$ROOT/build"
export LILYPOND ROOT TMP
one() {
  f=$1; id=$(echo "$f" | tr '/ ' '__'); mkdir -p "$TMP/$id"
  if "$LILYPOND" -I "$ROOT/include" -dno-point-and-click -o "$TMP/$id" "$ROOT/$f" > "$TMP/$id.log" 2>&1; then
    n=$(grep -c 'warning:' "$TMP/$id.log")
    if [ "$n" -gt 0 ]; then echo "WARN $n $f :: $(grep -m1 'warning:' "$TMP/$id.log" | sed 's|.*warning: ||')"
    else echo "PASS 0 $f"; fi
  else
    echo "FAIL - $f :: $(grep -m1 -iE 'error|fatal' "$TMP/$id.log" | sed "s|$ROOT/||")"
  fi
}
export -f one
cd "$ROOT"
printf '%s\n' "$@" | xargs -P "$(nproc)" -I{} bash -c 'one "$@"' _ {} | sort -k3 > "$ROOT/build/check-report.txt"
cat "$ROOT/build/check-report.txt"
p=$(grep -c '^PASS' build/check-report.txt); w=$(grep -c '^WARN' build/check-report.txt); x=$(grep -c '^FAIL' build/check-report.txt)
echo "== $p pass, $w pass-with-warnings, $x fail ($(($p+$w+$x)) files)"
rm -rf "$TMP"
[ "$x" -eq 0 ]
