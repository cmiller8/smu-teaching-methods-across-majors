# W04 Figure Sources

Every image file in `slides/W04/figures/` (10 files). Built figures (TikZ) are drawn inline in `W04.tex`. Frame numbers follow [../outline.md](../outline.md) (13 December polish).

| Frame | File | Origin | Credit / notes |
| --- | --- | --- | --- |
| 12 | `bloomberg-singapore-stay-cool-video.png` | Screenshot of the YouTube page, supplied by the instructor; shown whole, uncropped | Bloomberg Originals (CityLab), "How Singapore Uses Science to Stay Cool", YouTube, <https://www.youtube.com/watch?v=PM101DvvG4Q>; `\srefnote` on the frame. The figures quoted in the video are not on the slide (unverified) |
| 21 | `legacy-scatter-1.png` … `legacy-scatter-6.png` | Adapted from the course's previous INTS101 materials (instructor-provided): `Week 3 scatterplot activity.pptx`, slides 2–7, rendered with LibreOffice (PDF, then `pdftoppm -r 200`) and cropped to the plot only | No old slide text; the "SMU Classification: Restricted" label is cropped out. Shown as plots A–F on a 3 × 2 grid, with shared "Greenery →" and "Temperature →" labels added in LaTeX. Generic patterns, not Singapore data. Credited on the Sources frame (no footline line on the frame itself) |
| Extras X7 | `legacy-regression-groceries.png` | Adapted from the course's previous INTS101 materials (instructor-provided): `Week 3 slides.pptx`, slide 20, rendered as above and cropped to the plot (axes and axis labels kept) | Used only in the removed "Regression in Plain Words" frame (Extras). The fitted-line equation and the b0/b1 labels are cropped out, and the "rise/run" label is erased; the yellow intercept band and dashed guide lines stay. No classification label |
| 32 | `skit-every-meeting-about-ai.png` | Screenshot of the YouTube Short, supplied by the instructor | @fentifriedchicken, "Every Meeting About AI", YouTube Short, <https://www.youtube.com/shorts/nu7QDAr0mes>; `\srefnote` on the frame |
| 44 | `econ-w04-headline.png` | Crop of the section label, headline, standfirst, illustration and date from page 1 of the subscriber PDF of The Economist, "For artificial intelligence to thrive, it must explain itself" (Science & technology, 17 February 2018), supplied by the instructor; rendered at 200 dpi and cropped (the Save/Share buttons and an "advertisement" label whited out), the PDF unchanged | `\sref{Economist2018Explain}`; illustration credited on the page to Stephanie F. Scholz. The key points beside it are paraphrased, with no sentences from the article |

## To Be Supplied by the Instructor

Each is a light-grey placeholder in the deck with a commented `\includegraphics` line ready to swap in. Add a row above when the file arrives.

| Frame | File | Placeholder text |
| --- | --- | --- |
| 17 Sensors: Physical Systems and the Natural World | `data-sensors.png` | Visual supplied by instructor |
| 18 Sensors on People | `data-people.png` | Visual supplied by instructor (the Project Cozie workflow diagram would fit) |
| 19 Spatial Data | `data-spatial.png` | Visual supplied by instructor |
| 20 Data You Don't Have to Collect | `data-existing.png` | Visual supplied by instructor |
| 23 Simulation | `method-simulation.png` | Visual supplied by instructor |
| 24 Machine Learning | `method-ml.png` | Visual supplied by instructor |
| 25 Intervention-Based Research | `method-intervention.png` | Visual supplied by instructor |
| 36 AI Snake Oil | `ai-snake-oil-cover.jpg` | Book cover, supplied by instructor |
| 37 EAB Navigate | `case-eab-navigate.png` | Image, supplied by instructor |
| 38 HireVue | `case-hirevue.png` | Image, supplied by instructor |
| 39 UnitedHealth | `case-unitedhealth.png` | Image, supplied by instructor |

The Part C required-video screenshot is no longer needed (no required video in Part C since 13 December).

Not used: `Week 3 slides.pptx` slides 22–27 (the plots with a mean line) and 29–30 (the prediction plots), both optional in the plan.

Built in TikZ (new): the W1–W9 strip (frame 4), the W4–7 road (10), the boxed W1 question (14), the five questions (14), the three-column toolkit map (15), the four families (16, the same cards as W03's frame 22), the shared axis labels on the scatterplot grid (21), the confounder diagram (22), the three parts of accountability (34), the decide-and-sign-off chain (40), and the grey image placeholders (17–20, 23–25, 36–39). The layer stack and the field-trials-vs-simulation boxes are now only in Extras (X6, X17).
