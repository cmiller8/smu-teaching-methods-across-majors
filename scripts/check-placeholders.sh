#!/bin/sh
# List the placeholders left in a deck: \visual, \linkTBA, \qrTBA, \textTBA, and any
# \imageframe whose image is not yet in the deck's figures/ folder (it renders a
# \visual placeholder until the file is added).
# Usage: ./scripts/check-placeholders.sh W01   (or: template)
# Prints file:line, the macro and its description; ignores LaTeX comments and
# unprinted \iffalse ... \fi blocks (e.g. a deck's Extras).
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
awk -v f="${file#"$root"/}" -v figdir="$(dirname "$file")/figures" '
{
    line = $0
    out = ""; n = length(line)
    for (i = 1; i <= n; i++) {
        c = substr(line, i, 1)
        if (c == "\\") { out = out substr(line, i, 2); i++; continue }
        if (c == "%") break
        out = out c
    }
    # Skip unprinted blocks: from a line starting \iffalse to the line starting \fi
    if (out ~ /^[ \t]*\\iffalse([^A-Za-z]|$)/) { skipping = 1; next }
    if (skipping) { if (out ~ /^[ \t]*\\fi([^A-Za-z]|$)/) skipping = 0; next }
    rest = out
    while (match(rest, /\\(visual|linkTBA|qrTBA|textTBA)([^A-Za-z]|$)/)) {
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
    # \imageframe[<title>]{<file>}{<sources>}: a placeholder while figures/<file> is missing
    rest = out
    while (match(rest, /\\imageframe([^A-Za-z]|$)/)) {
        tail = substr(rest, RSTART + 11)
        rest = tail
        if (substr(tail, 1, 1) == "[") {          # skip the optional title, brackets balanced
            depth = 0
            for (i = 1; i <= length(tail); i++) {
                c = substr(tail, i, 1)
                if (c == "[") depth++
                if (c == "]" && --depth == 0) break
            }
            tail = substr(tail, i + 1)
        }
        if (!match(tail, /^[ \t]*\{[^}]*\}/)) continue
        img = substr(tail, RSTART, RLENGTH); sub(/^[ \t]*\{/, "", img); sub(/\}$/, "", img)
        if (system("test -f \"" figdir "/" img "\"") != 0) {
            printf "%s:%d: %-8s %s\n", f, NR, "imageframe", "figures/" img " not added yet"
            count++
        }
    }
}
END {
    if (count > 0) { printf "%d placeholder(s) left; the deck is not finished.\n", count; exit 1 }
    print "No placeholders left."
}' "$file"
