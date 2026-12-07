# INTS101 Methods Across Majors

Teaching materials for INTS101 Methods Across Majors at the College of Integrative Studies, Singapore Management University (AY2026–27 Term 2). The course introduces how research questions, evidence, and methods vary across disciplines, and how AI tools are changing research practice.

## Repository Layout

| Path | Contents |
| --- | --- |
| `course/` | LaTeX course outline (`outline/`), course overview, AI dimensions, shared references (`references.bib`), and plans for weeks 1–13 |
| `foundation/` | Short reference notes: methods taxonomy, glossary, selected readings, and a summary of the earlier course |
| `slides/` | Beamer sources: `theme/` for the style files, `template/` for a starter deck, and `W01/`–`W11/` for weekly decks. See [slides/README.md](slides/README.md) for the deck-building standard |
| `assets/figures/` | Original or openly licensed figures only |
| `scripts/build.sh` | Builds slides with `latexmk` |

## Building Slides

Requires a TeX distribution (e.g. TeX Live) with `latexmk`, `pdflatex`, Beamer, and the packages `sourcesanspro`, `sourcecodepro`, `MnSymbol`, `mathalpha`, `mathastext`, `booktabs`, `multirow`, and `xparse`.

```sh
./scripts/build.sh W01        # one week: slides/W01/W01.tex
./scripts/build.sh template   # template only
./scripts/build.sh all        # template plus every week that has a deck
./scripts/build.sh outline    # course outline: course/outline/INTS101_Course_Outline.tex
```

To start a week, copy `slides/template/WNN.tex` to `slides/WNN/WNN.tex` and follow [slides/README.md](slides/README.md). PDFs are written to `slides/build/`, which is not tracked.

The slide theme is built on [pmichaillat/latex-presentation](https://github.com/pmichaillat/latex-presentation) by Pascal Michaillat (MIT License). `slides/theme/presentation.sty` is included unmodified with its licence in `slides/theme/LICENSE-presentation.md`. Course-specific styling lives in `slides/theme/ints101.sty`.

The SMU logo is included in two places: `slides/theme/smu-logo.png` for the slides and `course/outline/smu-master-single-h-rgb-logo.png` for the outline header. If either is removed, the documents still compile; the slides leave the logo positions empty and the outline falls back to a text header.

The course outline is compiled in place. Its private contact details come from `course/outline/contact.tex`, which is not tracked; copy `contact.example.tex` to create it. Without it, the outline shows "see eLearn" placeholders.

## AI Use

Parts of this repository were drafted with the assistance of AI tools. The instructor reviews and edits AI-assisted drafts and is responsible for the published content. Readings are listed as citations only; copies of readings are not included.

## License

A license has not yet been chosen. Until one is added, no reuse rights are granted. See [LICENSE](LICENSE).
