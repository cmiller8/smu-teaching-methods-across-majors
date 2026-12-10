# W01 Figure Sources

Every visual in `slides/W01/W01.tex` (59 frames). Built figures are TikZ drawn inline in `W01.tex` (no separate files or scripts). Image frames use `\imageframe` (see `slides/README.md`): one image file in this folder, one line in the deck, one row here. Placeholders are `\visual`, `\qrTBA` or `\linkTBA` boxes; list the ones left with `./scripts/check-placeholders.sh W01`. Bibliographic sources are cited on the frames with `\sref` and listed on the Sources frame (frame 58); see `course/references.bib`.

Images that Clayton puts in a deck, and images he drops into this `figures/` folder, are his to use as they are and may be public. Images from INTS701 were copied read-only from the source PPTX via `background-work/notes/intro-image-demo/extracted/`. `figures/private/` (git-ignored) still holds `family-1.jpg` … `family-4.jpg`, which the deck no longer uses; `\privateimage` stays in the theme for future private photos.

Origin key: **own** = Clayton's photos, INTS701 decks or COR3001 lecture text; **recreate** = an idea redrawn from scratch, no image copied; **new** = made here for INTS101; **screenshot** = a capture of a public page, credited in the footline.

| Frame | Figure | Origin | Status | Made by / source | Licence / notes |
| --- | --- | --- | --- | --- | --- |
| 1 | Cover layout and SMU logo | Theme | Built | `ints101.sty`; `theme/smu-logo.png` | SMU logo: institutional branding, used only in the theme |
| 4 | Headshot | own (INTS701 W01 slide 4, `ppt/media/image2.jpeg`) | Used: `intro-headshot.jpg` | Fujifilm X-T1, 2015; embedded copyright field is blank | **Confirm it is Clayton's photo and that he holds the rights** |
| 4 | Flags (US, Singapore, Switzerland) beside the career timeline | own (INTS701 W01 slide 4, `image3.tiff`, `image4.tiff`, `image5.tiff`) | Used: `flag-us.png`, `flag-sg.png`, `flag-ch.png` (TIFF converted to PNG) | Placement follows the original slide | National flags; check the source if reused publicly |
| 4 | Career timeline (seven entries) | own (INTS701 W01 slide 4, editable text) | Built (table) | Text from the original slide, lightly edited | — |
| 5 | `singapore-2009.png`: when I first came to Singapore | own | Used (`\imageframe`) | Own photos (2009, NUS School of Design and Environment); `\srefnote{Own photos}` | Clayton's photos |
| 6 | `family-collage.png`: family collage | own | Used (`\imageframe`) | Own photos; `\srefnote{Own photos}` | Clayton's photos; replaces `private/family-1.jpg` … `family-4.jpg` |
| 7 | `lab-members.jpg`, `lab-site.png`: lab members and lab website capture | own (INTS701 W01 slide 7) | Used (`\includegraphics`; moved from `private/`) | Clayton's lab | Confirm the capture is current |
| 8 | Poll QR code | new | **Placeholder** (`\qrTBA`) | — | Add once the poll exists |
| 9 | Venn: architecture, engineering, data science → urban informatics | new | Built (TikZ) | Made here | Circle labels are my reading of the path |
| 10 | Two tracks (arrows and a "both tracks" card) | new | Built (TikZ) | Facts from the CIS undergraduate brochure (2026), `\sref{CIS2026}` | Course material |
| 11 | Proposal → capstone or thesis → BIS Colloquium | new | Built (TikZ) | Brochure facts, `\sref{CIS2026}` | Course material |
| 12 | Stacked bar of BIS CUs, INTS101 highlighted | new | Built (TikZ) | CU split (12 / 16 / 8) and Integrative Studies breakdown from the brochure, `\sref{CIS2026}` | Recheck against the current BIS page |
| 13 | Typographic quote | new | Built (TikZ) | Quote: Schlender & Tetzeli (2015), `\sref{Schlender2015}` | Short quotation with attribution |
| 14 | Extrinsic–intrinsic spectrum | new | Built (TikZ) | Made here | Course material |
| 15 | Semester timeline, W1–7 (Exploring and Utilising Knowledge) | new | Built (TikZ) | Course outline (weekly plan) | Course material |
| 16 | Semester timeline, W8–13 (Creating Knowledge) | new | Built (TikZ) | Course outline (weekly plan, assessment); W10 is the last in-person class | Course material |
| 17 | Parts A–D blocks | new | Built (TikZ) | Course outline | Course material |
| 18 | Preparation flow | new | Built (TikZ) | Course outline | Course material |
| 19 | Two project lanes | new | Built (TikZ) | Course outline | Course material |
| 20 | Grading bar | new | Built (TikZ) | Course outline (assessment weights) | Course material |
| 22 | Part B week cards | new | Built (TikZ) | Course outline; method-family colours are my classification | Course material |
| 23 | One question fanning out to four method cards | new | Built (TikZ) | Made here; examples are illustrative, not real studies | Course material |
| 24 | Quantitative–qualitative spectrum with SMU schools | new | Built (TikZ) | Made here; ranges are my rough judgement, flagged with `\srefnote` | A starting point for argument |
| 25 | Evidence label grid | new | Built (TikZ) | Made here | Course material |
| 26 | Pielke's four roles, 2×2 | recreate | Built (TikZ) | Idea after Pielke (2007), drawn from scratch, `\sref{Pielke2007}` | No image copied |
| 27 | Delaney Clause timeline | new | **Placeholder** | Dates (1958, 1996) are in the speaker notes; confirm against primary sources, then cite | — |
| 32 | AI-use poll results | new | **Placeholder** | — | Shown live in class |
| 34 | `sg-education-pathways.png`: Singapore education pathways diagram | screenshot (COR3001 W7 slide 32) | Used (`\imageframe`) | Ministry of Education (MOE), Singapore; credited with `\srefnote` | **TODO: MOE page URL not verified.** MOE's "Our Education System" page returned 404 and the booklet copy found by search was not reachable (December 2026); add the URL once verified. The diagram shows the pre-Full SBB secondary streams |
| 35 | `pisa-2022-ranking.png`: PISA 2022 ranking summary | screenshot (COR3001 W7 slide 33) | Used (`\imageframe`) | Wikipedia, "Programme for International Student Assessment", section "PISA 2022 ranking summary", `\sref{WikipediaPISA2026}`; primary source OECD (2023), `\sref{OECD2023}` (DOI verified) | Wikipedia text is CC BY-SA; credited in the footline |
| 37 | `ndr-2024-pm-wong.png`: National Day Rally 2024 video | screenshot (COR3001 W7 slide 35) | Used (`\imageframe`) | CNA, "[LIVE HD] National Day Rally 2024: PM Lawrence Wong's speech in English", YouTube, 18 August 2024, `\sref{CNA2024}` (link in the footline) | Played in class; timestamp TODO |
| 38 | `exam-stakes-headlines.png`: four exam-stakes headlines | screenshot (COR3001 W7 slide 36) | Used (`\imageframe`) | The Straits Times and CNA; all four articles in the footline, `\sref{Tushara2026,Ang2026,Thng2026,Tan2026}` | TODO (Clayton): check each article |
| 39 | — (text frame) | own text (COR3001 W7 slide 37) | Built | Clayton's lecture | Course material |
| 40 | `curiosity-sticks.png`: curiosity in the wild | own (COR3001 W7 slide 38) | Used (`\imageframe`) | Own photos; `\srefnote{Own photos}` | Clayton's photos |
| 41 | `curiosity-collection.png`: the collection grows | own (COR3001 W7 slide 39) | Used (`\imageframe`) | Own photos; `\srefnote{Own photos}` | Clayton's photos |
| 43 | Two columns (assessment vs curiosity) | new | Built (TikZ) | Own text (COR3001 W7 slides 41–43, short version; W10 goes deeper) | Course material |
| 44 | Threshold diagram with person icons | new | Built (TikZ) | Own text (COR3001 W7 slide 53) | Course material |
| 45 | Video still from the curiosity video | new | **Placeholder** | `\sref{Makai2026}`; timestamp TBA | Check the video's licence before using a still |
| 46 | Pathway: curiosity → questions → craving → capstone or thesis → career, with AI as an amplifier on each arrow | new | Built (TikZ) | Made here | Course material |
| 47 | Six-dimension wheel, Dim 1 highlighted | new | Built (TikZ, `\dimwheel` in `ints101.sty`) | Names and order from `course/dimensions.md` | Reusable every week |
| 49 | Bar chart: practice vs exam by group | new | **Placeholder** | Abstract numbers shown as text, `\sref{Bastani2025}`; chart needs figures from the paper | — |
| 50 | Dimension icons on the AI rules | new | Built (TikZ, `\dimicon`) | Course outline's AI policy | Course material |
| 54 | Three-person trio icon | new | Built (TikZ) | Made here | Course material |
| 56 | Studio rhythm timeline | new | Built (TikZ) | Made here | Course material |
| 57 | Next week's video link | new | **Placeholder** (`\linkTBA{Video}`) | Video not yet chosen | — |
