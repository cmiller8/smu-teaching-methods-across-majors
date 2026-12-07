#!/bin/sh
set -eu

usage() {
    printf 'Usage: %s [all|template|W01–W11]\n' "$0" >&2
}

if [ "$#" -gt 1 ]; then usage; exit 2; fi
target=${1:-all}
case "$target" in
    all|template|W0[1-9]|W1[01]) ;;
    *) usage; exit 2 ;;
esac

if ! command -v latexmk >/dev/null 2>&1; then
    printf 'latexmk is required to build the slides.\n' >&2
    exit 127
fi

root=$(CDPATH='' cd "$(dirname "$0")/.." && pwd -P)
slides=$root/slides

build() (
    cd "$slides/$1"
    out=$slides/build/$1
    mkdir -p "$out"
    latexmk -norc -pdf -pdflatex='pdflatex -no-shell-escape %O %S' \
        -interaction=nonstopmode -halt-on-error -file-line-error \
        -outdir="$out" main.tex
)

case "$target" in
    all)
        build template
        for week in W01 W02 W03 W04 W05 W06 W07 W08 W09 W10 W11; do
            if [ -f "$slides/$week/main.tex" ]; then build "$week"; fi
        done
        ;;
    *)
        if [ ! -f "$slides/$target/main.tex" ]; then
            printf 'No deck in slides/%s/. Copy slides/template/main.tex there to get started.\n' "$target" >&2
            exit 1
        fi
        build "$target"
        ;;
esac
