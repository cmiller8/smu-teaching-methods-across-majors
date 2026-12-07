# Building Weekly Decks: The INTS101 Slide Standard

Every weekly deck follows this standard. It is written for anyone, human or AI agent, who builds a deck for INTS101 Methods Across Majors.

## Layout

| Path | Contents |
| --- | --- |
| `theme/presentation.sty` | Upstream theme from [pmichaillat/latex-presentation](https://github.com/pmichaillat/latex-presentation), **unmodified** (MIT, see `theme/LICENSE-presentation.md`) |
| `theme/ints101.sty` | INTS101 style and SMU branding: part colours, cover, footline, frame titles, `\agendaitem`, `\partslide`, `\breakslide`, `\dimtag` |
| `theme/smu-logo.png` | SMU logo used on the cover and footline. Decks still compile without it; the logo slots are left empty |
| `template/WNN.tex` | Starter deck: cover, agenda, dividers, a content frame and a `\dimtag` frame |
| `WNN/` | One folder per week: `outline.md`, `WNN.tex`, `figures/` |
| `build/` | Compiled PDFs and auxiliary files (not tracked) |

Build with `./scripts/build.sh W03` (or `template`, or `all`). Change only `ints101.sty`; never edit `presentation.sty`.

## Inputs

- `course/weeks/WNN/README.md`: the week's theme, part content, `Dim` and preparation. This is the primary source for the week.
- `course/outline/INTS101_Course_Outline.tex`: the source of truth for course-level facts (assessment, submissions, readings, policies).
- `course/`: `overview.md`, `dimensions.md`, `references.bib` (verified citations), `projects.md`, `readings.md`.
- `foundation/`: methods taxonomy, glossary, course arc, selected readings.
- `background-work/` (legacy corpus, not tracked) is **read-only inspiration**. Rewrite ideas in your own words and never copy its text, images or slide layouts.

## Process

1. Write `slides/WNN/outline.md`: one line per frame, grouped by part, with the time per part. **Stop and wait for approval.**
2. Copy `template/WNN.tex` to `slides/WNN/WNN.tex` and write the deck from the approved outline.
3. Compile with `./scripts/build.sh WNN` until it is clean (see Checks).
4. Render key pages (`pdftoppm -r 60 -png slides/build/WNN/WNN.pdf /tmp/WNN`) and look at them: the cover, the agenda, every divider, the dense frames and the discussion frames.

## Deck Structure (About 30–35 Frames)

1. **Cover** (`[plain]`, `\titlepage`): `\title{INTS101 Methods Across Majors \textendash{} WNN: <theme>}`, `\author{Clayton Miller \textendash{} Associate Professor of Urban Informatics}`, the class date in `\date{}`. The large SMU logo appears automatically.
2. **Agenda** (no frame title) in exactly this two-block form:

   ```latex
   \begin{frame}
   What I assume you have already done:
   \begin{itemize}
   \agendaitem{prep}{Read <reading> and watched <video> (\textasciitilde 60 min)}
   \end{itemize}
   \medskip
   What I would like to cover today (times approximate):
   \begin{itemize}
   \agendaitem{partA}{<this week's Part A focus> -- 20 min}
   \agendaitem{partB}{<this week's Part B focus> -- 45 min}
   \agendaitem{breakgray}{Break -- 10 min}
   \agendaitem{partC}{<this week's Part C focus> -- 45 min}
   \agendaitem{partD}{In-class studio (<individual trios | group teams>) -- 30 min}
   \end{itemize}
   \end{frame}
   ```

   - Each agenda line describes **this week's actual content** (e.g. "Paradigms and what counts as knowledge -- 45 min"), not a generic part name.
   - Colours are fixed per part (table below).
   - Times are set here, in the slide standard; the course documents name the parts but give no timings. Use the defaults (20 + 45 + 10 + 45 + 30 = 150 min) unless the instructor asks for a change, and keep the total at the class length.
   - Special weeks follow their README: **W1** adds course logistics inside Part A; **W7** is the debate; **W11** is a recorded lecture; **W12–13** are oral exams.
3. `\partslide{A}{<Part A focus>}{20 min}`, then 3–5 frames.
4. `\partslide{B}{<Part B focus>}{45 min}`, then 6–8 input frames (~20 min) on the week's methods **and the practical research tools that go with them** (e.g. library databases and archives in W2, survey platforms and reference managers in W3, spreadsheets and statistics software in W4, qualitative coding software in W5, preregistration and open-science tools in W6, recorders, transcription and mapping in W9). Then **one discussion frame** with:
   - the prompt;
   - the timing: Reflect 3 / Discuss 10 / Synthesise 10–12;
   - the reading or video it draws on.
5. **Break**: `\breakslide{10 min}` (grey).
6. `\partslide{C}{<Part C focus>}{45 min}` (**Using AI for research and careers**), then 6–8 input frames on AI tools in general, following the week's Part C theme in `course/weeks/WNN/README.md`. Practical research tools belong in Part B, not here; Part C's link to Part B may be close or loose. In W1–W6 the frames include the week's `\dimtag` frame (`\dimtag{N}{<name>}` from `course/dimensions.md`, the question, and the scale). Then a discussion frame in the same format as Part B.
7. `\partslide{D}{In-class studio}{30 min}`, then **one frame**:
   - individual work in peer trios, or group debate teams of five to six;
   - the task;
   - the P# or G# submission and its deadline (from `course/projects.md`).
8. **Next week**: the reading and the video, one line each.
9. **Sources** frame, then `\lastslide`, then backup frames (use `\hyperlink`/`\beamergotobutton` to reach them).

Each part's agenda line and its `\partslide` divider use the same wording and the same colour.

## Colours

| Element | Name in `ints101.sty` | Hex |
| --- | --- | --- |
| Preparation ("already done") | `prep` | 0070C0 |
| Part A: Your degree and your capstone | `partA` | 00B050 |
| Part B: Research cultures and methods theory | `partB` | FF0000 |
| Break | `breakgray` | 7F7F7F |
| Part C: Using AI for research and careers | `partC` | 7030A0 |
| Part D: In-class studio | `partD` | ED7D31 |

**Colour discipline:**
- Use part colours only on the agenda, the dividers and `\dimtag`.
- Content slides stay black on white.
- For emphasis, use `\al`, `\alg`, `\alr` or `\alb` sparingly.

## Writing Rules

- One idea per frame. Frame titles are short statements in normal case; acronyms such as AI, SMU and BIS keep their capitals.
- At most 5 bullets per frame, about 12 words each. No paragraphs.
- Prefer a figure or table when the content has a shape (a comparison, a process, a spectrum).
- Tables use `booktabs` (`\toprule`, `\midrule`, `\bottomrule`; no vertical rules).
- Use overlays (`\pause`, `<2->`) only to reveal the steps of an argument.
- Put speaker notes in `\note{}`.

## Sources

- On slides, use short cites (Author Year). Give full citations on the Sources frame.
- Cite only sources listed in `course/readings.md` or ones you have verified exist (author, year, title, venue). **Never invent a source.** If you cannot verify one, leave it out and flag it.

## Figures

- Figures must be original (TikZ, or plots from code kept in `slides/WNN/figures/`) or openly licensed.
- Log each one in `slides/WNN/figures/SOURCES.md`: file, origin (made here, or URL), licence, author, and the script that generated it.
- PDFs are git-ignored repo-wide. Commit figure-generating code plus PNG/SVG output, or use TikZ.
- No logos or branding beyond the theme's SMU logo. No screenshots of copyrighted material unless openly licensed.

## Privacy (The Repository Is Public)

- No names of students, the TA or the previous instructor.
- No contact details, private links, LMS or meeting URLs.
- Nothing from `CLAUDE.local.md`.

## Checks Before Handing Over

- Zero compile errors. Fix overfull boxes over 5pt (`grep Overfull slides/build/WNN/WNN.log`).
- Rendered PNGs checked: nothing clipped, the agenda fits on one frame, divider colours match the agenda.
- Report: frame count per part, estimated talk time per part against the agenda times, and any uncertainties (unverified sources, missing README fields, timing assumptions).
