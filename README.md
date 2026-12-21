# INTS101 Methods Across Majors

Teaching materials for INTS101 Methods Across Majors at the College of Integrative Studies, Singapore Management University (AY2026–27 Term 2). The course introduces how research questions, evidence, and methods vary across disciplines, and how AI tools are changing research practice.

## Repository Layout

| Path | Contents |
| --- | --- |
| `course/` | LaTeX course outline (`outline/`), course overview, the six AI dimensions, the two projects, readings, shared references (`references.bib`), and plans for weeks 1–13 (`weeks/`) |
| `foundation/` | Short reference notes: methods taxonomy, glossary, selected readings, and a summary of the earlier course |
| `slides/` | Beamer sources: `theme/` for the style files, `template/` for a starter deck, and `WNN/` for each weekly deck (see Slide Decks below). See [slides/README.md](slides/README.md) for the deck-building standard |
| `assets/figures/` | Original or openly licensed figures only |
| `scripts/` | `build.sh` builds a deck or the outline with `latexmk`; `check-boxes.sh` fails a build on overfull or underfull boxes; `check-placeholders.sh` lists a deck's remaining placeholders |

## Slide Decks

The semester runs in two halves: **Exploring and Utilising Knowledge** (W1–7) and **Creating Knowledge** (W9–13). Each teaching week has four parts: A, the final project; B, research methods; C, AI and the six dimensions of AI use; D, a studio. In W9–10, A and B merge into one lecture, and C and D merge into the Research Plan Workshop. Each deck folder has an `outline.md` (the numbered frame list) and `figures/SOURCES.md` (image credits). Build a deck with `./scripts/build.sh WNN`.

Status as of 18 December 2026. "Placeholders" counts the red TBA labels still in the built PDF: images the instructor will supply, links, and facts still to be checked.

| Week | Date | Deck | Parts | Status |
| --- | --- | --- | --- | --- |
| [W01](slides/W01/) | Thu 14 Jan 2027 | Why We're Here: Motivation, Methods and Human Curiosity | A Welcome and Why the BIS · B The Research Toolkit · C Curiosity, Assessment and AI · D Find Your Focus (Proposal Step 1) | Built, 66 pages; 1 placeholder |
| [W02](slides/W02/) | Thu 21 Jan 2027 | Fields of Knowledge: How Disciplines Know and What AI Has Seen | A Your Competency Mix · B Research Cultures (1): Fields of Knowledge and How They Differ · C What AI Has Seen (Dim 2) · D Your Competency Mix studio (Proposal Step 2) | Built, 61 pages; 2 placeholders |
| [W03](slides/W03/) | Thu 28 Jan 2027 | Research Cultures and Human Judgment | A The Final Proposal and the Debate · B Research Culture in Context · C Prediction vs Judgment (Dim 3) · D Draft Research Question (Proposal Step 3) | Built, 62 pages; 2 placeholders |
| [W04](slides/W04/) | Thu 4 Feb 2027 | Numbers in the Real World: Quantitative Evidence and AI at Scale | A Your Research Plan, the Six Dimensions and the Debate · B Quantitative Evidence: Measuring Singapore's Heat · C Who Answers for AI (Dim 4) · D Debate Kickoff (Team Log 1) | Built, 52 pages; 15 placeholders |
| [W05](slides/W05/) | Thu 11 Feb 2027 | Words and Meaning: Qualitative Evidence and When AI Gets It Wrong | A Planning Your Degree With Your Competency Map · B Qualitative Evidence: Living and Working in Singapore's Heat · C When AI Is Wrong (Dim 5) · D Verify and Prepare (Team Log 2) | Built, 59 pages; 22 placeholders |
| [W06](slides/W06/) | Thu 18 Feb 2027 | Rigour and Trust: Causal Claims, Reflexivity and What Only People Can Earn | A Positioning Yourself and Preparing for the Debate · B Rigour and Trust, Worked Through Heat Stress · C Being Human: Curiosity, Connection and Trust (Dim 6) · D Build Both Cases (Team Log 3) | Built, 66 pages; 2 placeholders |
| W07 | Thu 25 Feb 2027 | The group debates (no deck) | Six team debates, 4 v 4 and 3 v 3 | Run from the debate brief on eLearn |
| W08 | | Recess | | |
| [W09](slides/W09/) | Thu 11 Mar 2027 | Building the Proposal: From Question to Method | A+B The Proposal; From Question to Method · Research Plan Workshop 1 (Proposal Step 4) | Built, 35 pages; 3 placeholders |
| [W10](slides/W10/) | Thu 18 Mar 2027 | Building the Proposal: Design, Ethics and the Oral Exam | A+B The Oral Exam; Design, Scope and Ethics · Research Plan Workshop 2 (Proposal Step 5: the peer-review notes, submitted at the end of class; the proposal is due at the end of W10) | Built, 34 pages; 4 placeholders |
| W11 | | Light recorded lecture, no class | Nothing due (the proposal is due at the end of W10); includes a mock oral exam | Not started |
| W12–13 | | Oral exams in small groups | | No deck |

**Threads across the decks.** The Singapore heat question ("How does Singapore's hot, humid climate affect the people who live here?") runs from W1 to W10. Alex Tan, a synthetic student from the IM Build demo (no real student's data), is the worked example for the competency map in W2, W5 and W6. One AI dimension is introduced each week from W1 to W6, and all six come together in the W7 debate.

## Building Slides

Requires a TeX distribution (e.g. TeX Live) with `latexmk`, `pdflatex`, `biber`, Beamer, and the packages `sourcesanspro`, `sourcecodepro`, `MnSymbol`, `mathalpha`, `mathastext`, `microtype`, `tikz`, `biblatex`, `booktabs`, `multirow`, `multicol`, `array`, `setspace`, `etoolbox`, and `bm`. Sources use APA style when `biblatex-apa` is installed, otherwise author–year.

```sh
./scripts/build.sh W01        # one week: slides/W01/W01.tex
./scripts/build.sh template   # template only
./scripts/build.sh all        # template plus every week that has a deck
./scripts/build.sh outline    # course outline: course/outline/INTS101_Course_Outline.tex
./scripts/check-placeholders.sh W01   # placeholders left in a deck
```

To start a week, copy `slides/template/WNN.tex` to `slides/WNN/WNN.tex` and follow [slides/README.md](slides/README.md). PDFs are written to `slides/build/`, which is not tracked. Every deck build also runs `scripts/check-boxes.sh` and fails on an overfull box over 2pt or any underfull box.

The slide theme is built on [pmichaillat/latex-presentation](https://github.com/pmichaillat/latex-presentation) by Pascal Michaillat (MIT License). `slides/theme/presentation.sty` is included unmodified with its licence in `slides/theme/LICENSE-presentation.md`. Course-specific styling lives in `slides/theme/ints101.sty`.

The SMU logo is included in two places: `slides/theme/smu-logo.png` for the slides and `course/outline/smu-master-single-h-rgb-logo.png` for the outline header. If either is removed, the documents still compile; the slides leave the logo positions empty and the outline falls back to a text header.

The course outline is compiled in place. Its private contact details come from `course/outline/contact.tex`, which is not tracked; copy `contact.example.tex` to create it. Without it, the outline shows "see eLearn" placeholders.

## AI Use

Parts of this repository were drafted with the assistance of AI tools. The instructor reviews and edits AI-assisted drafts and is responsible for the published content. Readings are listed as citations only; copies of readings are not included.

## License

This repository is dual-licensed; see [LICENSE](LICENSE) for the details.

- **Course content** (slides, lesson plans, course outline, notes and original figures): [Creative Commons Attribution-NonCommercial-ShareAlike 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) (CC BY-NC-SA 4.0). You may share and adapt it for non-commercial purposes with credit, under the same license.
- **Code** (the LaTeX style files in `slides/theme/` and the scripts in `scripts/`): [MIT License](LICENSE-CODE). `slides/theme/presentation.sty` keeps its own MIT License from Pascal Michaillat ([LICENSE-presentation.md](slides/theme/LICENSE-presentation.md)).
- **Third-party material is not covered.** Images, screenshots, charts and excerpts from other sources (credited in each deck's `figures/SOURCES.md`) stay under their owners' terms. The SMU name and logo are trademarks of Singapore Management University.

Suggested attribution: "INTS101 Methods Across Majors" by Clayton Miller, College of Integrative Studies, Singapore Management University, licensed under CC BY-NC-SA 4.0.
