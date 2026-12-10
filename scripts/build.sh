#!/bin/sh
# Build INTS101 slide decks with pdfTeX via latexmk.
#   ./scripts/build.sh W03       one week: slides/W03/W03.tex
#   ./scripts/build.sh template  the starter deck: slides/template/WNN.tex
#   ./scripts/build.sh all       template plus every week that has a deck (default)
#   ./scripts/build.sh outline   the course outline: course/outline/INTS101_Course_Outline.tex
# Deck PDFs and auxiliary files go to slides/build/<target>/ (not tracked).
# The outline builds in place in course/outline/ (PDF and aux files not tracked).
# -g forces a rebuild so adding or removing theme/smu-logo.* is always picked up.
# After each deck build, scripts/check-boxes.sh fails the build on overfull boxes
# over 2pt or any underfull box.
set -eu

usage() {
    printf 'Usage: %s [all|template|outline|W01-W13]\n' "$0" >&2
}

if [ "$#" -gt 1 ]; then usage; exit 2; fi
target=${1:-all}
case "$target" in
    all|template|outline|W0[1-9]|W1[0-3]) ;;
    *) usage; exit 2 ;;
esac

if ! command -v latexmk >/dev/null 2>&1; then
    printf 'latexmk is required to build the slides.\n' >&2
    exit 127
fi

root=$(CDPATH='' cd "$(dirname "$0")/.." && pwd -P)
slides=$root/slides

# Theme files (presentation.sty, ints101.sty, optional smu-logo.*) live in slides/theme.
# The trailing ':' keeps the default TeX search path.
TEXINPUTS=$slides/theme//:${TEXINPUTS:-}
export TEXINPUTS

# Deck source for a target: template/WNN.tex or WNN/WNN.tex
src() {
    if [ "$1" = template ]; then printf 'WNN.tex'; else printf '%s.tex' "$1"; fi
}

build() (
    cd "$slides/$1"
    out=$slides/build/$1
    mkdir -p "$out"
    latexmk -norc -g -pdf -pdflatex='pdflatex -no-shell-escape %O %S' \
        -interaction=nonstopmode -halt-on-error -file-line-error \
        -outdir="$out" "$(src "$1")"
    "$root/scripts/check-boxes.sh" "$1"
)

# Course outline: compiled in place, from inside course/outline/
build_outline() (
    cd "$root/course/outline"
    latexmk -norc -g -pdf -pdflatex='pdflatex -no-shell-escape %O %S' \
        -interaction=nonstopmode -halt-on-error -file-line-error \
        INTS101_Course_Outline.tex
)

case "$target" in
    outline)
        build_outline
        ;;
    all)
        build template
        for week in W01 W02 W03 W04 W05 W06 W07 W08 W09 W10 W11 W12 W13; do
            if [ -f "$slides/$week/$week.tex" ]; then build "$week"; fi
        done
        ;;
    *)
        if [ ! -f "$slides/$target/$(src "$target")" ]; then
            printf 'No deck at slides/%s/%s. Copy slides/template/WNN.tex there (renamed) to start.\n' \
                "$target" "$(src "$target")" >&2
            exit 1
        fi
        build "$target"
        ;;
esac
