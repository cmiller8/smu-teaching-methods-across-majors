# W02 Figure Sources

Every image file in `slides/W02/figures/`. Three groups:

- **SciVal screenshots** from the instructor's own INTS701 Studying Cities Week 2 deck ("Types of Data and Knowledge in Cities", 27 August 2026), copied read-only from the source PPTX and placed where the original slides had them. Credited in the footline with `\sref{ElsevierSciValTopics}` (the public Topics page) or `\sref{ElsevierSciVal}` (the platform).
- **Alex Tan screenshots** (`alex-*.png`), rendered from the im-build repository's `examples/student-demo/IM-Build_Step-1_Read-Your-Competency-Snapshot_Alex-Tan.html` (synthetic data, no real student). Credited in the footline with `\alexsrc` ("IM Build student demo: Alex Tan, a synthetic student"). The demo labels Alex's courses "completed"; the crops used on slides leave that word out, and should keep doing so if they are re-rendered.

- **Part C items** (`econ-w02-*.png`, `meyer-video-*.png`): crops from the required Economist article and a still from the required video, supplied by the instructor. Not downloaded from the web.

Built figures (TikZ) are drawn inline in `W02.tex`.

| Frame | File | Origin | Credit / notes |
| --- | --- | --- | --- |
| 6 | `alex-course-dsa201.png` | IM Build demo, Alex Tan competency snapshot: the DSA201 row of the course list | Synthetic data, no real student; `\alexsrc` |
| 7 | `alex-snapshot-header.png` | IM Build demo, Alex Tan competency snapshot: the page header (name and programme only) | Synthetic data, no real student; `\alexsrc` |
| 9 | `alex-course-list-1.png` | IM Build demo, Alex Tan competency snapshot: course list, first 9 courses (COR-IS1702 to ACCT101), without the section heading | Synthetic data, no real student; `\alexsrc` |
| 9 | `alex-course-list-2.png` | IM Build demo, Alex Tan competency snapshot: course list, last 10 courses (STRA301 to RSCH201) | Synthetic data, no real student; `\alexsrc` |
| 11 (optional) | `alex-seven-area-scores.png` | IM Build demo, Alex Tan competency snapshot: "Professional Track evidence (seven competency areas)" table | Synthetic data, no real student; `\alexsrc` |
| 12 | `alex-radar-scores.png` | IM Build demo, Alex Tan competency snapshot: seven-area radar chart and score list | Synthetic data, no real student; `\alexsrc` |
| 14 | `alex-pillar-bar.png` | IM Build demo, Alex Tan competency snapshot: pillar composition bar | Synthetic data, no real student; `\alexsrc` |
| 13 | `alex-score-table.png` | IM Build demo, Alex Tan competency snapshot: worked example and score-calculation table | Synthetic data, no real student; `\alexsrc` |
| Not used | `alex-course-list.png` | IM Build demo, Alex Tan competency snapshot: the whole course list in one crop (superseded by the two halves above) | Synthetic data, no real student |
| Not used | `alex-evidence-at-a-glance.png` | IM Build demo, Alex Tan competency snapshot: "Evidence at a glance" panel | Synthetic data, no real student |
| Not used | `alex-role-overlap.png` | IM Build demo, Alex Tan competency snapshot: SkillsFuture role-overlap table | Synthetic data, no real student |
| 47 (C12) | `econ-w02-headline.png` | Crop of the headline and illustration from the subscriber PDF of The Economist, "AI firms will soon exhaust most of the internet's data" (Schools brief, 23 July 2024), supplied by the instructor | `\sref{Economist2024Data}`; the slide outline beside it is paraphrased, with no sentences from the article |
| 48 (C13) | `econ-w02-data-wall-chart.png` | Crop of the "Hitting the data wall" chart from the same subscriber PDF, supplied by the instructor | Footline: "Source: Epoch AI, via The Economist (2024)" (`\srefnote`) |
| 51 (C16) | `meyer-video-real-intelligence.png` | Screenshot of Edan Meyer, "The AI Scaling Problem" (YouTube), supplied by the instructor | `\sref{Meyer2025}`. Shown whole and uncropped, as supplied (it includes the browser's YouTube header and the recommendations panel) |
| 21 | `scival-topics-overview.png` | INTS701 W2, S017 | SciVal Topics page; `ElsevierSciValTopics` |
| 23 | `scival-topic-methodology.png` | INTS701 W2, S019 | SciVal Topics methodology panel; `ElsevierSciValTopics` |
| 24, 26 | `scival-smu-topic-wheel.png` | INTS701 W2, S020, S022 | SciVal; `ElsevierSciVal` |
| 25, 26 | `scival-nus-topic-wheel.png` | INTS701 W2, S021, S022 | SciVal; `ElsevierSciVal` |
| 27 | `scival-cis-topic-wheel.png` | INTS701 W2, S023 | SciVal; `ElsevierSciVal` |
| 24, 25, 27 | `scival-legend-a.png`, `scival-legend-b.png` | INTS701 W2, S020–S023 | SciVal legend, two halves; `ElsevierSciVal` |
| 28 | `scival-drilldown-header.png`, `scival-drilldown-wheel.png`, `scival-drilldown-table.png` | INTS701 W2, S024 | SciVal drill-down; `ElsevierSciVal` |
| 29–33 | `scival-legend-physical-systems.png`, `scival-legend-natural-world.png`, `scival-legend-human-health.png`, `scival-legend-human-behavior.png` | Crops of the legend (INTS701 W2, S025–S029) | SciVal; `ElsevierSciVal` |

Built in TikZ (new): the W1–W3 strip (frame 4), the two organising questions (frame 5), the seven competency areas and four pillars (frame 10; colours taken from the IM Build snapshot's CSS: A `378ADD`, B `BA7517`, C `E24B4A`, D `1D9E75`), the year-by-year boxes (frame 14), the boxed W1 question (frames 18, 38 and 44), the five-scale ladder (frame 38, C3), the "How much can AI see?" gauge and the scale-frame layout (`\aigauge`, `\scaleframe`; frames 39–43, C4–C8), the five scales of context with a thumbnail of each scale photo (frame 44, C9).

Placeholders (`\textTBA`): frame 4 (Proposal Step 1 patterns) and the Polanyi image on frame 50 (`figures/polanyi.png`, from the Wikipedia article on Polanyi's paradox, to be supplied by the instructor; log its licence here when it is added). List them with `./scripts/check-placeholders.sh W02`.

Scale photos for Part C, frames 39–43 (C4–C8), supplied by the instructor from Pexels (free to use under the Pexels licence; credit given anyway). Resized to 1800 px on the long side. On the slides each photo fills the same 6.9 × 5.9 cm slot and is cropped in LaTeX only (`\coverimg`: scaled to cover, then clipped; the portrait globe and surveyor photos lose top and bottom, the landscape photos a little at the sides); the files are unchanged. Frame 44 (C9) shows a 2.5 × 1.5 cm thumbnail of each, cropped the same way, with all five credits in its footline.

| Frame | File | Source | Credit line |
|---|---|---|---|
| 39 (C4, Global) | `scale-global-globe.jpg` | Pexels photo 8542360 | Photo: Mikhail Nilov / Pexels |
| 40 (C5, Regional) | `scale-regional-monsoon-rain.jpg` | Pexels photo 37557220 | Photo: Md Nadim Mahmud / Pexels |
| 41 (C6, City) | `scale-city-singapore.jpg` | Pexels photo 15480459 | Photo: RealCereal / Pexels |
| 42 (C7, Group) | `scale-group-outdoor-workers.jpg` | Pexels photo 20541452 | Photo: Komet Flicker / Pexels |
| 43 (C8, Individual) | `scale-individual-surveyor.jpg` | Pexels photo 33262694 | Photo: Farah Sayyed / Pexels |
