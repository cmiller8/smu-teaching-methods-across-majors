#!/bin/sh
# Fail on box warnings in a deck's LaTeX log.
# Usage: ./scripts/check-boxes.sh W01   (or: template)
#   - Overfull \hbox or \vbox by more than 2pt: error.
#   - Underfull \hbox or \vbox: error. TeX reports these as badness, not points,
#     so any underfull box counts.
# Prints each offending warning with its source lines; exit status 1 if any remain.
# build.sh runs this after every deck build.
set -eu

if [ "$#" -ne 1 ]; then
    printf 'Usage: %s WNN|template\n' "$0" >&2
    exit 2
fi
case "$1" in
    template|W0[1-9]|W1[0-3]) ;;
    *) printf 'Usage: %s WNN|template\n' "$0" >&2; exit 2 ;;
esac

root=$(CDPATH='' cd "$(dirname "$0")/.." && pwd -P)
if [ "$1" = template ]; then name=WNN; else name=$1; fi
log=$root/slides/build/$1/$name.log
[ -f "$log" ] || { printf 'No log at %s; build the deck first.\n' "$log" >&2; exit 2; }

awk -v limit=2 -v f="${log#"$root"/}" '
/^Overfull \\[hv]box \(/ {
    amount = $0; sub(/^Overfull \\[hv]box \(/, "", amount); sub(/pt.*/, "", amount)
    if (amount + 0 > limit) { print f ": " $0; bad++ }
    next
}
/^Underfull \\[hv]box / { print f ": " $0; bad++; next }
END {
    if (bad > 0) { printf "%d box warning(s) over the limit (overfull > %spt, or underfull).\n", bad, limit; exit 1 }
    print "Box check passed: no overfull box over " limit "pt and no underfull box."
}' "$log"
