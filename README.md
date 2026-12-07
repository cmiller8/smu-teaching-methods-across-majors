# INTS101 Methods Across Majors

Teaching materials for INTS101 Methods Across Majors at the College of Integrative Studies, Singapore Management University (AY2026–27 Term 2). The course introduces how research questions, evidence, and methods vary across disciplines, and how AI tools are changing research practice.

## Repository Layout

| Path | Contents |
| --- | --- |
| `course/` | Course overview, AI dimensions, projects, readings, and outlines for weeks 1–13 |
| `foundation/` | Short reference notes: methods taxonomy, glossary, selected readings, and a summary of the earlier course |
| `slides/` | Beamer sources: `shared/` for the preamble and macros, `template/` for a starter deck, and `W01/`–`W11/` for weekly decks |
| `assets/figures/` | Original or openly licensed figures only |
| `scripts/build.sh` | Builds slides with `latexmk` |

## Building Slides

Requires a TeX distribution that includes `latexmk`, `pdflatex`, and Beamer.

```sh
./scripts/build.sh            # template plus every week that has a main.tex
./scripts/build.sh template   # template only
./scripts/build.sh W03        # one week
```

To start a week, copy `slides/template/main.tex` into `slides/WNN/`. PDFs are written to `slides/build/`, which is not tracked.

## AI Use

Parts of this repository were drafted with the assistance of AI tools. The instructor reviews and edits AI-assisted drafts and is responsible for the published content. Readings are listed as citations only; copies of readings are not included.

## License

A license has not yet been chosen. Until one is added, no reuse rights are granted. See [LICENSE](LICENSE).
