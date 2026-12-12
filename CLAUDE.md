# INTS101 Methods Across Majors

This repository contains teaching materials for INTS101 Methods Across Majors at the College of Integrative Studies, Singapore Management University (AY2026–27 Term 2).

- `course/`: course documents. `course/outline/INTS101_Course_Outline.tex` is the source of truth for course-level facts; `course/weeks/WNN/README.md` plans each week; `course/references.bib` holds verified shared references.
- `foundation/`: concise, rewritten methods reference material.
- `slides/`: Beamer sources; follow `slides/README.md` (the deck-building standard) when building weekly decks.
- `scripts/build.sh`: builds the course outline (`outline`), the slide template, or week decks with `latexmk`.

Keep the repository small and text-first. Use original or openly licensed figures with documented provenance. Verify citations, do not include copies of readings, and never add student records, private links, or internal drafts. Treat legacy teaching materials as private references; write new explanations rather than copying their text.

## Formats

- Use LaTeX for every course deliverable: the course outline, slides (Beamer, in `slides/`), handouts, assignment briefs, rubrics, proposal templates and exam materials. Markdown is only for repository navigation and planning notes.
- Course outline: keep the registered course description and the four learning objectives verbatim, and keep the University Policies section in SMU's wording. Change these only if the instructor explicitly asks.
- Shared references: `course/references.bib` (biblatex) is built from the outline's readings, with verified entries only and no guessed volume or page numbers. Slides cite it per frame with `\sref` (biblatex/biber; see `slides/README.md`). Citations appear only at the bottom of the slide, with no markers in the text. The outline's own citations are not yet switched to it. Every entry needs a verified `doi` or `url`.
- Private details (emails, office, TA, student names) live only in gitignored `contact.tex` files (copy `contact.example.tex`) or in `CLAUDE.local.md`, never in tracked files.
- SMU logos are committed: `course/outline/smu-master-single-h-rgb-logo.png` (outline header) and `slides/theme/smu-logo.png` (slide cover and footline). Both are copies of the official SMU master logo (horizontal, RGB).
