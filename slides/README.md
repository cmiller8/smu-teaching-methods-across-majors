# Building Weekly Decks: The INTS101 Slide Standard

Every weekly deck follows this standard. It is written for anyone, human or AI agent, who builds a deck for INTS101 Methods Across Majors.

## Layout

| Path | Contents |
| --- | --- |
| `theme/presentation.sty` | Upstream theme from [pmichaillat/latex-presentation](https://github.com/pmichaillat/latex-presentation), **unmodified** (MIT, see `theme/LICENSE-presentation.md`) |
| `theme/ints101.sty` | INTS101 style and SMU branding: part colours, cover, footline, frame titles, `\agendaitem`, `\partslide`, `\breakslide`, `\dimname`, `\dimtag`, `\dimwheel`, `\dimicon`, `\dimicons`, the You → AI → You loop (`\loopdiagram[<hl>]` full size, `\loopdiagram*[<hl>]` as an inset; `<hl>` is a step such as `ground` or `curate`, or a phase: `you`, `ai`, `decide`), the studio frame body (`\studioplan[<hl>]{<objectives>}{<ways to work>}`), the four-line submission footer (`\submissionfooter`, and `\footerreminder` for Before Next Week), per-slide citations (`\sref`, `\srefnote`; loads `biblatex`), image frames (`\imageframe`), grey lead lines (`\lead`; `DarkGray` is darkened here for projectors), and the placeholders `\visual`, `\linkTBA`, `\qrTBA` |
| `theme/course-info.tex` | Course facts shared by every deck: `\classlocation` and `\instructorline` (loaded by `ints101.sty`) |
| `theme/smu-logo.png` | SMU logo used on the cover and footline. Decks still compile without it; the logo slots are left empty |
| `template/WNN.tex` | Starter deck: cover, agenda, dividers (Part C with its subtitle), a content frame with `\sref`, an image frame (`\imageframe`), the "From the reading" frame, the discussion frames and a `\dimtag` frame |
| `WNN/` | One folder per week: `outline.md`, `WNN.tex`, `figures/` |
| `build/` | Compiled PDFs and auxiliary files (not tracked) |

Build with `./scripts/build.sh W03` (or `template`, or `all`). `latexmk` runs `biber` for the citations and reruns until the footline heights settle; the build then runs `./scripts/check-boxes.sh` and fails on any overfull box over 2pt or any underfull box. List placeholders still in a deck with `./scripts/check-placeholders.sh W03`. Change only `ints101.sty` and `course-info.tex`; never edit `presentation.sty`.

## Inputs

- `course/weeks/WNN/README.md`: the week's theme, part content, `Dim` and preparation. This is the primary source for the week.
- `course/outline/INTS101_Course_Outline.tex`: the source of truth for course-level facts (assessment, submissions, readings, policies).
- `course/`: `overview.md`, `dimensions.md`, `references.bib` (verified citations; the decks cite it directly), `projects.md`, `readings.md` (required vs optional items per week).
- `foundation/`: methods taxonomy, glossary, course arc, selected readings.
- `background-work/` (legacy corpus, not tracked) is **read-only inspiration**. Rewrite ideas in your own words and never copy its text, images or slide layouts.
  - Exception: images from Clayton's own INTS701 decks may be copied (read-only) into `slides/WNN/figures/` once he confirms he owns them and that anyone shown has consented. Log each one in `SOURCES.md` with its source deck and slide.

## Process

1. Write `slides/WNN/outline.md`: one line per frame, grouped by part, with the time per part. **Stop and wait for approval.**
2. Copy `template/WNN.tex` to `slides/WNN/WNN.tex` and write the deck from the approved outline.
3. Compile with `./scripts/build.sh WNN` until it is clean (see Checks).
4. Render every frame (`pdftoppm -r 80 -png slides/build/WNN/WNN.pdf /tmp/WNN`) and look at them: the cover, the agenda, every divider, the dense frames, the discussion frames, and every frame with footline citations (nothing may touch them).
5. Replace placeholders as figures, links and QR codes become available (see Placeholders).

## Deck Structure (About 30–35 Frames; W1 Is Longer)

1. **Cover** (`[plain]`, `\titlepage`). Each deck sets, in its preamble:

   ```latex
   \newcommand{\weeklabel}{Week N}
   \newcommand{\classdate}{Thursday 14 January 2027}
   \title{<the week's theme>}
   ```

   The cover reads, centred from top to bottom: `\weeklabel` (the most prominent text), the theme, "INTS101 Methods Across Majors", `\instructorline`, then `\classdate` · `\classlocation` in small type, and the large SMU logo. The course name, `\instructorline` and `\classlocation` come from `theme/course-info.tex`; don't set `\author` or `\date`.
2. **Agenda** (no frame title) in exactly this two-block form:

   ```latex
   \begin{frame}
   What I assume you have already done:
   \begin{itemize}
   \agendaitem{prep}{Read <reading> and watched <video>, with one or two comments or questions on each}
   \end{itemize}
   \medskip
   What I would like to cover today (times approximate):
   \begin{itemize}
   \agendaitem{partA}{<this week's Part A focus> -- 20 min}
   \agendaitem{partB}{<this week's Part B focus> -- 45 min}
   \agendaitem{breakgray}{Break -- 10 min}
   \agendaitem{partC}{<this week's Part C focus> -- 45 min}
   \agendaitem{partD}{In-Class Studio (<individual trios | group teams>) -- 30 min}
   \end{itemize}
   \end{frame}
   ```

   - Each agenda line describes **this week's actual content** (e.g. "Paradigms and What Counts as Knowledge -- 45 min"), not a generic part name.
   - Colours are fixed per part (table below).
   - Times are set here and in each week's lesson plan. The four parts keep their order, but **their lengths vary with each week's content**; a typical week is A 20, B 45, break 10, C 45 and D 30 (150 min). Use the week's own minutes from its lesson plan (`course/weeks/WNN/README.md`), and keep the total at the class length.
   - Special weeks follow their README: **W1** adds course logistics inside Part A; **W7** is the debate; **W11** is a recorded lecture; **W12–13** are oral exams.
3. `\partslide{A}{<Part A focus>}{20 min}`, then 3–5 frames. Part A is **taught, with no in-class activity**: the week's practical step for the final project and competency map. W1 runs longer (most frames light and visual, three of them single images) because it adds the introductions and course logistics.
4. `\partslide{B}{<Part B focus>}{45 min}`, then instruction on the week's research culture and methods **and the practical research tools that go with them** (e.g. SciVal topic maps in W2, survey platforms and reference managers in W3, spreadsheets and statistics software in W4, qualitative coding software in W5, preregistration and open-science tools in W6, recorders, transcription and mapping in W9). If one of the week's two discussions sits in Part B, the instruction ends by presenting its item, then the **discussion** (below); a Part B with no discussion runs as a lecture.
5. **Break**: `\breakslide{10 min}` (grey).
6. `\partslide[][<subtitle>]{C}{<Part C focus>}{45 min}` (**Using AI for research and careers**). Every Part C divider carries a **one-line subtitle linking that week's Part B to AI** (W1: "What AI knows is built from the evidence people created with these methods, over decades and centuries."). Then instruction on AI tools in general, following the week's Part C theme in `course/weeks/WNN/README.md`. Practical research tools belong in Part B, not here. In W1–W6 the frames include the week's `\dimtag` frame (`\dimtag{N}{\dimname{N}}`, the question and the scale from `course/dimensions.md`); `\dimwheel{N}` draws the six dimensions with dimension N highlighted. Then whichever of the week's discussions sit in Part C (below).
7. `\partslide{D}{<Part D focus>}{30 min}`, then usually **one frame** (W1 uses three to set up the trios):
   - individual work in peer trios, or group debate teams (formed from the competency evidence; size to be confirmed);
   - the task;
   - the P# or G# submission and its deadline (from `course/projects.md`).

### Instruction and Discussion (Parts B and C)

Each week has **two discussions of about 15 minutes: one on the required video and one on the required Economist article**. Either can sit in Part B or Part C, wherever it fits the week's content, so a part may hold both, one or none; a part with no discussion runs as a lecture. **Week 1 has only one discussion, on the video** (in Part C). Instruction fills the rest of each part, whatever length the week gives it. The rhythm of each discussion is the same every week so students can prepare.

1. **Instruction.** Content frames on the week's ideas. Before each discussion, the instruction **presents its item** (the video or the Economist article), in frames titled "From the Reading: …" or "From the Video: …" or with the item's own title (its question, method, key evidence, and one figure, passage or moment worth arguing about).
2. **Discussion (~15 min), one frame each.** Titled "Discussion" or "Your Comments": the prompt and its follow-ups, plus a source line ("Draws on: …", with `\sref` on any cited item). Students bring one or two written comments or questions on each required reading and video. Speaker notes can add further follow-ups. The part ends on its last discussion frame.
3. **No required item?** When a part has no required reading or video that week, the instruction ends with a case, and the discussion draws on that case instead.
4. **Exception: W1** has a single discussion, on the curiosity video, in Part C. W1 Part B has no discussion: it sets out the semester and why we create evidence. W1's Economist article is read for background and mentioned in Part C, not discussed.

"Required" means discussed in class (except W1's Economist article, which is read for background); "Optional (for interest)" items are never assumed, so optional readings may appear in instruction but never carry the discussion. No pair work, games or "talk to your partner" activities in Parts B or C. Activities belong only in the Part D studio.

8. **Next week** ("Before Next Week", one block): the week's submission and the required reading and video, one line each (`\sref` on each).
9. **Sources** frame (`\printbibliography`; see Citations), then `\lastslide`, then backup frames (use `\hyperlink`/`\beamergotobutton` to reach them).

Each part's agenda line and its `\partslide` divider use the same wording and the same colour.

### Deck-Wide Rules (Every Deck, Now and Later)

- **No Takeaway frames.** A part ends on its last content or discussion frame.
- **Discussions sit in Part B or Part C**, wherever the week's plan puts them; both may sit in the same part. Each discussion gets its own frame.
- **No Studio Rhythm frames.** Part D's timing goes in the speaker notes of the brief.
- **No Getting Help block** on Before Next Week.
- **No Final Project Kit and no kit items**, in frames, speaker notes or outlines.
- **The worked-example student is Alex Tan**, a synthetic student from the IM Build demo (`im-build` repository, `examples/student-demo/`; no real student's data). Credit the demo on every frame that shows him.

### The Six AI Dimensions

Part C introduces one dimension a week in W1–6, in this order (`course/dimensions.md` holds the questions and scales; `\dimname{N}` prints the names):

| # | Name | Week |
| --- | --- | --- |
| 1 | Emotional investment | W1 |
| 2 | Scales of context | W2 |
| 3 | Friction and judgment | W3 |
| 4 | Accountability | W4 |
| 5 | Liability | W5 |
| 6 | Human connection and trust | W6 |

Trios and the oral-exam cluster round are "Dim 3 (friction) in practice".

### The B–C Thread

What a foundation model knows is an aggregation of the evidence people produced, over decades and centuries, with the methods Part B teaches. AI is a powerful way to find and extract it, which is why the Exploring and Utilising Knowledge half (W1–7) leans on it; it can only remix what was recorded, which is why Creating Knowledge (W9–13) asks students to add something new. The Part C divider subtitle states that week's version of this link.

## Colours

| Element | Name in `ints101.sty` | Hex |
| --- | --- | --- |
| Preparation ("already done") | `prep` | 0070C0 |
| Part A: Your final project and your competency map | `partA` | 00B050 |
| Part B: Research culture and methods | `partB` | FF0000 |
| Break | `breakgray` | 7F7F7F |
| Part C: Using AI for research and careers | `partC` | 7030A0 |
| Part D: In-class studio | `partD` | ED7D31 |

**Colour discipline:**
- Use part colours only on the agenda, the dividers and `\dimtag`.
- Content slides stay black on white.
- For emphasis, use `\al`, `\alg`, `\alr` or `\alb` sparingly.

## Writing Rules

- One idea per frame. Frame titles are short and in **title case**, as are the cover theme, divider titles, agenda part names and column headings (e.g. "About Me: Why the BIS", "What AI Is and Isn't"). Capitalise major words and the first word after a colon; keep articles, short prepositions and "and"/"vs" lowercase; acronyms such as AI, SMU and BIS keep their capitals. Body text, bullets and speaker notes stay in sentence case.
- At most 5 bullets per frame, about 12 words each. No paragraphs.
- Prefer a figure or table when the content has a shape (a comparison, a process, a spectrum).
- Type sizes: body text 11pt; labels inside figures at least `\small` (10pt). Footline citations are set automatically at `\tiny`; use `\footnotesize` only for placeholders, and `\tiny` for the Sources frame. Sparse frames (discussion prompts) may go up to `\Large`. If content doesn't fit, cut words or redesign the figure rather than shrinking type. Don't scale TikZ text with `transform shape`; scale the geometry only.
- Tables use `booktabs` (`\toprule`, `\midrule`, `\bottomrule`; no vertical rules).
- Use overlays (`\pause`, `<2->`) only to reveal the steps of an argument.
- Put speaker notes in `\note{}`.

## Placeholders

When a planned figure, link or QR code doesn't exist yet, use a placeholder from `ints101.sty` so the gap is obvious on the slide:

| Macro | Renders |
| --- | --- |
| `\imageframe[<title>]{<file>}{<sources>}` with a missing file | A `\visual` box the size of the image area, naming the missing file |
| `\visual[<width>][<height>]{<description>}` | A light-grey dashed box with "VISUAL" and the description in small text. Width defaults to `0.85\textwidth`; height defaults to 0.36 × width (1.6–4.4 cm) |
| `\linkTBA{<label>}` | "<label>: link TBA" in red |
| `\qrTBA[<size>]` | A square dashed box labelled "QR code TBA" (default 2.8 cm) |
| `\textTBA{<what>}` | "<what>: TBA" in bold red, for missing text |

Say in the description what the figure will show and where it comes from (own, recreate, new). **A deck is finished only when no placeholders remain.** `./scripts/check-placeholders.sh WNN` lists any that are left (file, line, macro, description; placeholders inside unprinted `\iffalse … \fi` blocks such as Extras are skipped) and exits with status 1 until there are none.

## Citations (Per-Slide Footline)

Every source shown or used on a frame is cited on that frame. **Citations appear only at the bottom of the slide, with no markers in the text.** The grey `\source{}` line is retired (it still compiles, with a warning, as a `\srefnote`).

- **Setup.** `ints101.sty` loads `biblatex` with `course/references.bib` (`style=apa` when `biblatex-apa` is installed, otherwise `authoryear` with DOIs and URLs on). `latexmk` runs `biber`. Decks keep `hidelinks` in `\hypersetup`, so links have no boxes.
- **`\sref{key1,key2}`** prints nothing in the slide body (no superscripts, no numbers) and adds the full citations to that frame's footline. Citing the same key again on a frame lists it once. `word \sref{key} word` keeps a single space.
- **`\srefnote{text}`** does the same (prints nothing, registers the text) for a free-text source: "Own photo", "After X", "My placement of …".
- **Footline.** Small logo left, slide number right, and the frame's full citations between them (authors, title, venue, year, clickable DOI or URL), without numbers, de-duplicated within the frame and separated by " · ": regular weight, black, `\tiny`; DOIs and URLs are coloured `0070C0`. Frames without citations keep the plain footline.
- **Space.** The usable text area shrinks by the height of that frame's citations (measured on the previous run and stored in the `.aux`), so content that would reach them raises an overfull `\vbox` (caught by the box check) instead of overlapping. A frame may carry more than three citations (W1's exam-stakes headlines carry four); **more than six** gives a package warning. When a frame has many citations, make room by shrinking the image or the content, never by letting it overlap the footline: `\imageframe` does this automatically. Long links that overflow a little are fine.
- **Placement.** Put `\sref` on body text, a figure label or a lead line, never inside `\frametitle`.
- **Sources frame.** `\printbibliography[heading=none]` in two `multicols` columns with `\renewcommand*{\bibfont}{\tiny\setstretch{1}\raggedright}`: everything cited or `\nocite`d in the deck.
- **Bib entries.** Cite only verified sources (author, year, title, venue). Every entry needs a `doi` or `url`, added only once verified; `references.bib` lists the gaps in its header. **Never invent a source.** If you cannot verify one, leave it out and flag it.

## Image Frames

A frame that is a single image (a photo, a screenshot, a scanned page) uses `\imageframe` from `ints101.sty`:

```latex
\imageframe[<title>]{<file>}{<sources>}
\note{<optional speaker notes>}
```

- `<title>` is optional. With a title, the image sits under the frame title; without one, it fills the frame.
- `<file>` is a file in the deck's `figures/` folder (`slides/WNN/figures/<file>`).
- `<sources>` takes `\sref{...}` and/or `\srefnote{...}` (or is left empty). Nothing is printed beside the image; the full citations go in the footline as on any frame.
- The image is scaled to the largest size that fits the text area above the footline citations, keeps its aspect ratio and is centred. More citations mean a taller footline and a smaller image, never an overlap.
- Put speaker notes in a `\note{}` straight after the macro.
- If the file is not there yet, the frame shows a `\visual` placeholder of the same size, and `./scripts/check-placeholders.sh WNN` lists it.

Workflow: (1) drop the file in `slides/WNN/figures/`; (2) add one `\imageframe` line to the deck; (3) log the file in `slides/WNN/figures/SOURCES.md` (file, frame, source or credit, licence). Example from W01:

```latex
\imageframe[Singapore Is Rethinking the Stakes]{exam-stakes-headlines.png}{\sref{Tushara2026,Ang2026,Thng2026,Tan2026}}
\note{Play in class.}
```

## Figures

- Figures must be original (TikZ, or plots from code kept in `slides/WNN/figures/`) or openly licensed.
- Log each one in `slides/WNN/figures/SOURCES.md`: file, origin (made here, or URL), licence, author, and the script that generated it.
- PDFs are git-ignored repo-wide. Commit figure-generating code plus PNG/SVG output, or use TikZ.
- No logos or branding beyond the theme's SMU logo. No screenshots of copyrighted material unless openly licensed, with one exception: images Clayton puts in a deck, or drops into a `figures/` folder, are his to use as they are and may be public. Credit each one on its frame (`\sref` or `\srefnote`) and log it in `SOURCES.md`.

## Privacy (The Repository Is Public)

- No names of students, the TA or the previous instructor.
- No contact details, private links, LMS or meeting URLs.
- Nothing from `CLAUDE.local.md`.

## Checks Before Handing Over

- Zero compile errors, and `./scripts/check-boxes.sh WNN` passes (no overfull box over 2pt, no underfull box; the build runs it).
- `./scripts/check-placeholders.sh WNN` run, and its list included in the report.
- Every frame rendered at 80 dpi and checked: nothing clipped, nothing touching the footline citations, the agenda fits on one frame, divider colours match the agenda.
- Report: frame count per part, estimated talk time per part against the agenda times, and any uncertainties (unverified sources, missing README fields, timing assumptions).
