# W01 Figure Sources

Every visual in `slides/W01/W01.tex` (61 frames). Built figures are TikZ drawn inline in `W01.tex` (no separate files or scripts). Image frames use `\imageframe` (see `slides/README.md`): one image file in this folder, one line in the deck, one row here. Placeholders are `\visual`, `\qrTBA` or `\linkTBA` boxes; list the ones left with `./scripts/check-placeholders.sh W01`. Bibliographic sources are cited on the frames with `\sref` and listed on the Sources frame (frame 60); see `course/references.bib`.

Images that Clayton puts in a deck, and images he drops into this `figures/` folder, are his to use as they are and may be public. Images from INTS701 were copied read-only from the source PPTX via `background-work/notes/intro-image-demo/extracted/`. `figures/private/` (git-ignored) still holds `family-1.jpg` … `family-4.jpg`, which the deck no longer uses; `\privateimage` stays in the theme for future private photos.

Origin key: **own** = Clayton's photos, INTS701 decks or COR3001 lecture text; **recreate** = an idea redrawn from scratch, no image copied; **new** = made here for INTS101; **screenshot** = a capture of a public page, credited in the footline.

| Frame | Figure | Origin | Status | Made by / source | Licence / notes |
| --- | --- | --- | --- | --- | --- |
| 1 | Cover layout and SMU logo | Theme | Built | `ints101.sty`; `theme/smu-logo.png` | SMU logo: institutional branding, used only in the theme |
| 4 | Headshot | own (INTS701 W01 slide 4, `ppt/media/image2.jpeg`) | Used: `intro-headshot.jpg` | Fujifilm X-T1, 2015; embedded copyright field is blank | **Confirm it is Clayton's photo and that he holds the rights** |
| 4 | Flags (US, Singapore, Switzerland) beside the career timeline | own (INTS701 W01 slide 4, `image3.tiff`, `image4.tiff`, `image5.tiff`) | Used: `flag-us.png`, `flag-sg.png`, `flag-ch.png` (TIFF converted to PNG) | Placement follows the original slide | National flags; check the source if reused publicly |
| 4 | Career timeline (seven entries) | own (INTS701 W01 slide 4, editable text) | Built (table) | Text from the original slide, lightly edited | — |
| 5 | `family-collage.png`: family collage | own | Used (`\imageframe`, no source line) | Own photos | Clayton's photos; replaces `private/family-1.jpg` … `family-4.jpg` |
| 6 | `singapore-2009.png`: when I first came to Singapore | own | Used (`\imageframe`, no source line) | Own photos (2009, NUS School of Design and Environment) | Clayton's photos |
| 7 | `lab-site.png`, `lab-members.jpg`: lab website capture and lab members, side by side at the same height | own (INTS701 W01 slide 7) | Used (`\includegraphics`, image-frame style; no caption or source line; moved from `private/`) | Clayton's lab | Confirm the capture is current |
| 8 | Poll QR code | new | **Placeholder** (`\qrTBA`) | — | Add once the poll exists |
| 9 | Venn: architecture, engineering, data science → urban informatics | new | Built (TikZ) | Made here | Circle labels are my reading of the path |
| 10 | Two tracks (arrows and a "both tracks" card) | new | Built (TikZ) | Facts from the CIS undergraduate brochure (2026), `\sref{CIS2026}` | Course material |
| 11 | Thesis vs capstone table and Colloquium card ("Start at the End") | new | Built (table, TikZ card) | Facts paraphrased from the CIS Senior Thesis Guide (INTS401) and Capstone Project Guide (INTS402/403), 2026, `\srefnote` | Course material; the guides are SMU-restricted, so paraphrase only |
| 12 | Backward design: four-year strip, Year 2 highlighted, arrow back from Year 4 | new | Built (TikZ) | CIS Professional Track Competencies Advising Guide (2026), `\srefnote` | Course material |
| 13 | What IM Build is: three-step flow | new | Built (TikZ) | Steps from the IM Build README (competency snapshot, AI-assisted session, Competency Map report), `\srefnote` | Course material |
| 14 | Stacked bar of BIS CUs, INTS101 highlighted | new | Built (TikZ) | CU split (12 / 16 / 8) and Integrative Studies breakdown from the brochure, `\sref{CIS2026}` | Recheck against the current BIS page |
| 15 | Typographic block quote with matching large marks | new | Built (text, `\quotemark` in the deck preamble) | Quote: Schlender & Tetzeli (2015), `\sref{Schlender2015}` | Short quotation with attribution |
| 16 | Extrinsic–intrinsic spectrum | new | Built (TikZ) | Made here | Course material |
| 17 | Semester timeline, W1–7 (Exploring and Utilising Knowledge) | new | Built (TikZ) | Course outline (weekly plan) | Course material |
| 18 | Semester timeline, W8–13 (Creating Knowledge) | new | Built (TikZ) | Course outline (weekly plan, assessment); W10 is the last in-person class | Course material |
| 19 | Parts A–D blocks | new | Built (TikZ) | Course outline | Course material |
| 20 | Preparation flow | new | Built (TikZ) | Course outline | Course material |
| 21 | Two project lanes | new | Built (TikZ) | Course outline | Course material |
| 22 | Grading bar | new | Built (TikZ) | Course outline (assessment weights) | Course material |
| 24 | Part B week cards | new | Built (TikZ) | Course outline; method-family colours are my classification | Course material |
| 25 | One question (Singapore's hot, humid climate) fanning out to four method cards | new | Built (TikZ) | Made here; examples are illustrative, not real studies | Course material |
| 26 | Quantitative–qualitative spectrum with SMU schools | new | Built (TikZ) | Made here; ranges are my rough judgement, flagged with `\srefnote` | A starting point for argument |
| 27 | Evidence label grid | new | Built (TikZ) | Made here | Course material |
| 28 | Two purposes: Research Track → senior thesis, Professional Track → capstone | new | Built (TikZ) | Made here; track colours as frames 10–11 | Course material |
| 29 | Research path cycle (question → gap → method → evidence → peer review → knowledge), six boxes round a rounded rectangle with an arrow between each pair | new | Built (TikZ) | Made here | Course material |
| 30 | Business case flow (decision → options → evidence → costs, benefits, risks → recommendation → action), numbered, two rows | new | Built (TikZ) | Made here | Course material |
| 31 | Thesis vs capstone table for one question | new | Built (table, track swatches) | Made here; the heat question as on frame 25 | Course material |
| 32 | Source icons (studies, reports, datasets, business cases) feed an AI model that outputs predictions | new | Built (TikZ, `\pageicon`, `\gridicon`, `\charticon` in the deck preamble) | Made here | Course material |
| 36 | `sg-education-pathways.png`: Singapore education pathways diagram | screenshot (COR3001 W7 slide 32) | Used (`\imageframe`) | Ministry of Education (MOE), Singapore; credited with `\srefnote` | **TODO: MOE page URL not verified.** MOE's "Our Education System" page returned 404 and the booklet copy found by search was not reachable (December 2026); add the URL once verified. The diagram shows the pre-Full SBB secondary streams |
| 37 | `pisa-2022-ranking.png`: PISA 2022 ranking summary | screenshot (COR3001 W7 slide 33) | Used (`\imageframe`) | Wikipedia, "Programme for International Student Assessment", section "PISA 2022 ranking summary", `\sref{WikipediaPISA2026}`; primary source OECD (2023), `\sref{OECD2023}` (DOI verified) | Wikipedia text is CC BY-SA; credited in the footline |
| 39 | `ndr-2024-pm-wong.png`: National Day Rally 2024 video | screenshot (COR3001 W7 slide 35) | Used (`\imageframe`) | CNA, "[LIVE HD] National Day Rally 2024: PM Lawrence Wong's speech in English", YouTube, 18 August 2024, `\sref{CNA2024}` (link in the footline) | Played in class; timestamp TODO |
| 40 | `exam-stakes-headlines.png`: four exam-stakes headlines | screenshot (COR3001 W7 slide 36) | Used (`\imageframe`) | The Straits Times and CNA; all four articles in the footline, `\sref{Tushara2026,Ang2026,Thng2026,Tan2026}` | TODO (Clayton): check each article |
| 41 | — (text frame) | own text (COR3001 W7 slide 37) | Built | Clayton's lecture | Course material |
| 42 | `curiosity-sticks.png`: curiosity in the wild | own (COR3001 W7 slide 38) | Used (`\imageframe`, no source line) | Own photos | Clayton's photos |
| 43 | `curiosity-collection.png`: the collection grows | own (COR3001 W7 slide 39) | Used (`\imageframe`, no source line) | Own photos | Clayton's photos |
| 45 | Two columns (assessment vs curiosity) | new | Built (TikZ) | Own text (COR3001 W7 slides 41–43, short version; W10 goes deeper) | Course material |
| 46 | Threshold diagram with person icons | new | Built (TikZ) | Own text (COR3001 W7 slide 53) | Course material |
| 47 | `curiosity-video-youtube.png`: the curiosity video's YouTube page | screenshot | Used (`\imageframe`) | Screenshot of the YouTube page, supplied by the instructor. The Upgrade with Makai (2026), `\sref{Makai2026}`; the URL is in the footline citation | Public page, credited in the footline |
| 48 | — (text frame: open questions from the video, the Part C discussion) | new | Built | The video (`\sref{Makai2026}`); the speaker note keeps the findings and figures as reported in the video | The underlying studies are cited in the video, not in `references.bib` |
| 49 | Pathway: curiosity → questions → craving → capstone or thesis → career, with AI as an amplifier on each arrow | new | Built (TikZ) | Made here | Course material |
| 50 | Six-dimension wheel, Dim 1 highlighted | new | Built (TikZ, `\dimwheel` in `ints101.sty`) | Names and order from `course/dimensions.md` | Reusable every week |
| 52 | The gap: what you know, not yet imagined, curiosity between, AI closes it in seconds | new | Built (TikZ) | Made here, after the video's framing (`\sref{Makai2026}`) | Course material |
| 53 | Dimension icons on the AI rules | new | Built (TikZ, `\dimicon`) | Course outline's AI policy | Course material |
| 54 | Loop of four cards (plan, build, check, revise); repository QR code | new | Built (TikZ; `qrcode` package) | Made here; QR encodes the repository URL | Course material |
| 56 | Three-person trio icon | new | Built (TikZ) | Made here | Course material |
| 58 | Studio rhythm timeline | new | Built (TikZ) | Made here | Course material |
| 59 | Next week's video link | new | **Placeholder** (`\linkTBA{Video}`) | Video not yet chosen | — |
