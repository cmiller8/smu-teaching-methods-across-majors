#!/bin/sh
# List the placeholders left in a deck: \visual, \linkTBA and \qrTBA.
# Usage: ./scripts/check-placeholders.sh W01   (or: template)
# Prints file:line, the macro and its description; ignores LaTeX comments.
# Exit status: 0 when none remain (the deck is finished), 1 when some remain.
set -eu

if [ "$#" -ne 1 ]; then
    printf 'Usage: %s WNN|template\n' "$0" >&2
    exit 2
fi

root=$(CDPATH='' cd "$(dirname "$0")/.." && pwd -P)
case "$1" in
    template) file=$root/slides/template/WNN.tex ;;
    W0[1-9]|W1[0-3]) file=$root/slides/$1/$1.tex ;;
    *) printf 'Usage: %s WNN|template\n' "$0" >&2; exit 2 ;;
esac
[ -f "$file" ] || { printf 'No deck at %s\n' "$file" >&2; exit 2; }

# Strip comments (an unescaped % to end of line), then report each placeholder
# with the text of its last {...} argument on the same line.
awk -v f="${file#"$root"/}" '
{
    line = $0
    out = ""; n = length(line)
    for (i = 1; i <= n; i++) {
        c = substr(line, i, 1)
        if (c == "\\") { out = out substr(line, i, 2); i++; continue }
        if (c == "%") break
        out = out c
    }
    rest = out
    while (match(rest, /\\(visual|linkTBA|qrTBA)([^A-Za-z]|$)/)) {
        tail = substr(rest, RSTART)
        macro = substr(rest, RSTART + 1, RLENGTH - 1); sub(/[^A-Za-z]$/, "", macro)
        desc = ""
        if (macro != "qrTBA" && match(tail, /\{[^}]*\}/)) {
            # \visual[w][h]{desc}: skip optional args to the first brace group
            desc = substr(tail, RSTART + 1, RLENGTH - 2)
        }
        printf "%s:%d: %-8s %s\n", f, NR, macro, desc
        count++
        rest = substr(rest, index(rest, "\\" macro) + length(macro) + 1)
    }
}
END {
    if (count > 0) { printf "%d placeholder(s) left; the deck is not finished.\n", count; exit 1 }
    print "No placeholders left."
}' "$file"
