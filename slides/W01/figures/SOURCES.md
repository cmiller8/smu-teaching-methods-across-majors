# W01 Figure Sources

Every visual in `slides/W01/W01.tex`. Built figures are TikZ drawn inline in `W01.tex` (no separate files or scripts). Placeholders are `\visual`, `\qrTBA` or `\linkTBA` boxes; list the ones left with `./scripts/check-placeholders.sh W01`.

Images from INTS701 were copied read-only from the source PPTX via `background-work/notes/intro-image-demo/extracted/`. Lab-member headshots (INTS701 W01 slide 7) were left out because they show other people.

Origin key: **own** = Clayton's INTS701 decks; **recreate** = an idea redrawn from scratch, no image copied; **new** = made here for INTS101.

| Frame | Figure | Origin | Status | Made by / source | Licence / notes |
| --- | --- | --- | --- | --- | --- |
| 4 | Headshot | own (INTS701 W01 slide 4, `ppt/media/image2.jpeg`) | Used: `intro-headshot.jpg` | Fujifilm X-T1, 2015; embedded copyright field is blank | **Confirm it is Clayton's photo and that he holds the rights** |
| 4 | Flags (US, Singapore, Switzerland) beside the career timeline | own (INTS701 W01 slide 4, `image3.tiff`, `image4.tiff`, `image5.tiff`) | Used: `flag-us.png`, `flag-sg.png`, `flag-ch.png` (TIFF converted to PNG) | Placement follows the original slide | National flags; check the source if reused publicly |
| 4 | Career timeline (seven entries) | own (INTS701 W01 slide 4, editable text) | Built (TikZ) | Text from the original slide, lightly edited | — |
| 5 | Photo collage (one large, two small) | own (INTS701 W01 slides 5–6) | **Placeholder** (3 boxes) | Original photos show other people | Use only with their consent, or choose photos without identifiable faces |
| 6 | BUDS Lab website capture | own (INTS701 W01 slide 7, `ppt/media/image12.png`) | Used: `budslab-site.png` | Clayton's lab site | Confirm the capture is current |
| 1 | Cover layout and SMU logo | Theme | Built | `ints101.sty`; `theme/smu-logo.png` | SMU logo: institutional branding, used only in the theme |
| 7 | Venn: architecture, engineering, data science → urban informatics | new | Built (TikZ) | Made here | Circle labels are my reading of the path; confirm |
| 8 | Poll QR code and link | new | **Placeholder** (`\qrTBA`, `\linkTBA{Poll}`) | — | Add once the poll exists |
| 9 | Live poll results | new | **Placeholder** | — | Shown live in class |
| 10 | Typographic quote | new | Built (TikZ) | Quote: Schlender & Tetzeli (2015) | Short quotation with attribution |
| 11 | Extrinsic–intrinsic spectrum | new | Built (TikZ) | Made here | Course material |
| 12 | Stacked bar of BIS CUs, INTS101 highlighted | new | Built (TikZ) | CU split (12 / 16 / 8) from the brief; INTS101 as one of 4 Integrative Studies Core CUs checked against SMU's BIS programme information (web, Dec 2026) | Recheck against the current BIS page |
| 13 | Semester timeline with milestones | new | Built (TikZ) | Course outline (weekly plan, assessment) | Course material |
| 14 | Parts A–D blocks and grading bar | new | Built (TikZ) | Course outline (assessment weights) | Course material |
| 16 | One question fanning out to four method cards | new | Built (TikZ) | Made here; examples are illustrative, not real studies | Course material |
| 17 | Quantitative–qualitative spectrum with SMU schools | new | Built (TikZ) | Made here; ranges are my rough judgement | Flagged on the slide as a starting point for argument |
| 18 | Evidence label grid | new | Built (TikZ) | Made here | Course material |
| 19 | Pielke's four roles, 2×2 | recreate | Built (TikZ) | Idea after Pielke (2007), drawn from scratch; axes checked against secondary summaries of the book | No image copied |
| 20 | Delaney Clause timeline | new | **Placeholder** | Dates (1958, 1996) are in the speaker notes; confirm against primary sources | — |
| 21 | Video still from the risk video | new | **Placeholder** (+ `\linkTBA{Video}`) | Video not yet chosen | Check the video's licence before using a still |
| 26 | AI-use poll results | new | **Placeholder** | — | Shown live in class |
| 27 | Jagged frontier diagram | new | Built (TikZ) | Schematic after Dell'Acqua et al. (2026); not data | Labelled "schematic, not data" on the slide |
| 28 | Bar chart: inside vs outside the frontier | new | **Placeholder** | Abstract numbers shown as text; chart needs figures from the paper's results | — |
| 29 | Centaurs and cyborgs task strips | new | Built (TikZ) | Schematic after Dell'Acqua et al.; check the 2026 version keeps the terms | Labelled "schematic" on the slide |
| 30 | Six-dimension wheel, Dim 1 highlighted | new | Built (TikZ, `\dimwheel` in `ints101.sty`) | Names from `course/dimensions.md` | Reusable every week |
| 31 | Bar chart: practice vs exam by group | new | **Placeholder** | Abstract numbers shown as text; chart needs figures from the paper | — |
| 35 | Three-person trio icon | new | Built (TikZ) | Made here | Course material |
| 37 | Studio rhythm timeline | new | Built (TikZ) | Made here | Course material |
| 38 | Next week's video link | new | **Placeholder** (`\linkTBA{Video}`) | Video not yet chosen | — |
