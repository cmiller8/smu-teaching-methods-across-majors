# W01 Outline: Why We're Here

Week 1 · Thursday 14 January 2027 · SOSS/CIS Classroom 3-2. Theme: "Why we're here: motivation, methods and human curiosity". 59 frames.

Sources: `course/weeks/W01/README.md`, `course/outline/INTS101_Course_Outline.tex`, `course/dimensions.md`, `course/references.bib`. Visual sources: **own** (Clayton's photos, INTS701 decks and COR3001 lecture text), **recreate** (an idea redrawn from scratch in TikZ), **new** (built here), **screenshot** (a public page, credited in the footline). Single-image frames use `\imageframe`. Every figure is logged in `figures/SOURCES.md`. Sources are cited per frame with `\sref` (footline) and listed on the Sources frame.

Preparation (any time before class): skim the course outline on eLearn; watch the curiosity video and note one or two comments or questions on it (W1's only discussion, in Part C); read The Economist, "Could AI help scientists with their paperwork?" (14 October 2026; PDF on eLearn) for background: it is mentioned in Part C, not discussed. No Part B reading or video. No optional reading this week.

W1 contains nothing from the previous offering of INTS101. Pielke's four roles and the Delaney Clause case are shelved in `background-work/shelf/pielke-delaney/` (possible W2 or W3).

## Timing

| Block | Frames | Time |
| --- | --- | --- |
| Front | 1–2 | before 9:00 |
| Part A: Welcome and Why the BIS | 3–21 (19 frames incl. divider; frames 5–7 are images) | 9:00–9:20, 20 min |
| Part B: The Research Toolkit | 22 divider; instruction 23–31 (27–31 the core), ending on 31 | 9:20–10:05, instruction only |
| Break | 32 | 10:05–10:15 |
| Part C: Curiosity, Assessment and AI | 33 divider; the story and the video 34–46 (about 18 min, including the NDR clip); discussion on 47 (15–20 min, straight after the video); close 48–53 (about 8 min: the craving pathway, the dimensions, the AI rules and how I used AI); ends on 53 | 10:15–11:00 |
| Part D: Find Your Focus | 54–56 | 11:00–11:30 |
| Close | 57–59 | by 11:30 |

No Part B discussion this week: Part B sets out the semester and why we create evidence.

## Front (2 frames)

1. Cover: Week 1; "Why We're Here: Motivation, Methods and Human Curiosity".
2. Agenda. Already done (no time slot: students can prepare any time): skim the course outline on eLearn; watch the curiosity video and note one or two comments or questions on it; read The Economist's "Could AI help scientists with their paperwork?" for background. Today: A Welcome and Why the BIS – 20; B The Research Toolkit – 45; Break – 10; C Curiosity, Assessment and AI – 45; D Find Your Focus – 30.

## Part A: Welcome and Why the BIS (20 min; frames 3–21)

3. Divider A: Welcome and Why the BIS.
4. A little bit about me: headshot and career timeline with flags. *Own (INTS701).*
5. A little bit about me: family. *`\imageframe`, `family-collage.png`; own photos; no source line.*
6. When I first came to Singapore (2009). *`\imageframe`, `singapore-2009.png`; own photos (2009, NUS School of Design and Environment); no source line.*
7. Building and Urban Data Science Lab: `lab-site.png` (the lab website) and `lab-members.jpg` side by side at the same height, filling the frame; title only, no caption or source line.
8. Why the BIS: my path as an individualised major. *New: Venn.*
9. Getting to know you: your turn. *Poll QR only (`\qrTBA`).*
10. Where you're heading: two tracks. *New; `\sref{CIS2026}`.*
11. Start at the end: thesis vs capstone (reworked from "What each track produces"). Side by side: length (thesis two terms; capstone one or two terms); supervision (supervisor, at least 6 meetings; advisor plus a required industry mentor); final output (thesis 10,000–12,000 words; report about 6,000 words); both end at the CIS Colloquium (30 minutes plus 30 minutes of questions). "Everything in INTS101 builds toward this." *New: table; `\srefnote` to the CIS Senior Thesis and Capstone Project guides (2026), paraphrased.*
12. Backward design: CIS advises settling the capstone or thesis direction by the end of Year 2; most of this class is in Year 2. *New: four-year strip, Year 2 highlighted, an arrow back from Year 4; `\srefnote` to the CIS advising guide (2026).*
13. Where INTS101 sits (36 CUs). *New; `\sref{CIS2026}`.*
14. The quote: Jobs to Cook. *New: block quote with matching large grey opening and closing marks; attribution on its own line, right-aligned: "— Steve Jobs, to Tim Cook", `\sref{Schlender2015}`.*
15. Intrinsic vs extrinsic: which lasts? *New: spectrum.*
16. The Semester: Exploring and Utilising Knowledge (W1–7). Week labels: W1 Why We're Here, W2 Fields of Knowledge, W3 Research Cultures and Human Judgment, W4 Numbers in the Real World, W5 Words and Meaning, W6 Rigour and Trust, W7 The AI Debate. Each week's note wraps in its own column (`\scriptsize`); W7's badge is an "All six" pill. *New: timeline.*
17. The Semester: Creating Knowledge (W9–13). W9 reads "Building the Proposal: From Question to Method" (Proposal Step 4) and W10 "Design, Ethics and the Oral Exam" (Proposal Step 5; consultations; last in-person class). Note: W9 covers question, literature, gap and method, plus Workshop 1 (Proposal Step 4); W10 covers the oral-exam game plan, design, scope and ethics, plus Workshop 2 (Proposal Step 5). Notes wrap in their own columns: W10 "full draft, trio review; last in-person class", W11 "proposal + Proposal Step 6 (video pitch) due", W12–13 "small groups, no devices or AI". *New: timeline.*
18. Every class: Parts A–D (A "Your Final Project and Your Competency Map", B "Research Culture and Methods", C "Using AI for Research and Careers", D "In-Class Studio"); A is taught; two discussions a week, on the video and the Economist article, in B or C; D is hands-on. Note: part lengths vary by week. *New: blocks.*
19. How you prepare: required vs optional; in class, instruction, then "Two discussions each week: the video and the Economist article (in Part B or C)". Note: part lengths vary by week; W1 has one discussion, on the video; W1's Economist article is read for background. The reading and video sit in their own column under the "Before class (flipped slot)" label; both arrows end on the comments box's left edge. *New: flow.*
20. Two projects. Group lane: "Teams formed from your course histories" (team size not yet decided); T marker on the W3/W4 boundary; footer: "W7 debate: how much will AI change a job in your area?" and legend "T = teams posted on eLearn before W4, D = debate" *New: lanes.*
21. How you're graded: one short phrase per row (participation: discussions and studios; weekly studio submissions: Proposal Steps 1–6 and Team Logs 1–3, best 8 of 9; group debate: evidence work, debate and peer evaluation, 30; research proposal in the CIS format for your track, 15; oral exam, 25), the weight bar (0–20, 20–30, 30–60, 60–75, 75–100), "Full details on eLearn". *From the course outline.*

## Part B: The Research Toolkit (45 min; frames 22–31)

Instruction only. No Part B discussion this week: Part B sets out the semester and why we create evidence. Frames 27–31 are the core; Part B ends on 31.

22. Divider B.
23. Part B this semester: lead "Each week: research culture, methods and practical tools" (unchanged). Cards, titles only (no tool lines), each centred in its card at `\small\bfseries`, using the weekly plans' wording: W1 Research Toolkit and Why We Create Evidence; W2 Research Cultures (1): Fields of Knowledge and How They Differ; W3 Research Cultures (2): How Fields Study Heat in Cities; W4 Quantitative Evidence; W5 Qualitative Evidence; W6 Rigour on Both Sides; W9 From Question to Method (mixed); W10 Design, Scope and Ethics (mixed). *New: week cards with fixed heights; titles never hyphenated.*
24. How different fields would study Singapore's heat: "How does Singapore's hot, humid climate affect the people who live here?" Economist: productivity, power bills; sociologist: who is exposed (outdoor workers, older residents); data scientist: sensors and satellites, mapped street by street; historian: how housing and land use changed the city's heat. *New: fan-out.*
25. The toolkit map. *New: range chart; `\srefnote` (my placement, not a ranking).*
26. What counts as evidence. *New: label grid.*
27. Why we create evidence: two purposes, adding to the body of knowledge (Research Track → senior thesis) and informing decisions (Professional Track → capstone). *New: two columns in the track colours of frames 10–11.*
28. Evidence for knowledge: the research path. Question → what's known and the gap → method → new evidence → peer review → the body of knowledge grows. What counts: rigour, transparency, a genuine contribution. *New: cycle of six boxes round a rounded rectangle (two rows, about 1 cm apart), with an arrow between each pair and back to the start; "What counts" in its own column.* TODO: one example from my own published research.
29. Evidence for decisions: the business case. A six-node cycle mirroring frame 28 (same rounded rectangle, gray!18): a decision to make → options → good-enough evidence → weigh costs, benefits and risks → recommend and act → monitor the results → back to the start. What counts: relevance, timeliness, the cost of being wrong, in its own column. A contrast line underneath: research asks "what is true?"; decisions ask "what should we do, given what we know now?" *New: cycle.* TODO: one example from industry or practice.
30. Same question, two purposes: "How does Singapore's hot, humid climate affect the people who live here?" as a senior thesis ("How do heat and humidity shape how older residents use public space?" months to years; peer review) and as a capstone with a partner ("Should the town council add shade to this estate's walkways?" weeks; a recommendation). What changes: audience, standard of proof, timeline, output. *New: side-by-side table.*
31. From the world's evidence to AI's predictions: every study, report, dataset and business case joins the world's record; AI models learn from that record to make predictions about how to solve problems, so AI is only as good as the evidence people created. Speaker note: the bridge to Part C's divider subtitle. *New: source icons feed a model box, which outputs predictions.* The speaker note closes Part B with the point: "Researchers create evidence to add to what we know; professionals use evidence to decide; AI draws on both."

## Break (frame 32)

32. Break – 10 min.

## Part C: Curiosity, Assessment and AI (45 min; frames 33–53)

Text frames 34, 37, 40 and 43 recreate the COR3001 Big Questions W7 slides (welfare and meritocracy in Singapore): each source slide's title over its text, as in the original. The images replace that deck's pictures.

33. Divider C. Subtitle: "What AI knows is built from the evidence people created with these methods, over decades and centuries." Note: this is why the Exploring and Utilising Knowledge half leans on AI.
34. Why Singapore sorts by merit. *Own text (S030).*
35. How Singapore does meritocracy in education. *`\imageframe`, `sg-education-pathways.png` (S032); `\srefnote` to MOE.* TODO: MOE page URL (not verified).
36. Singapore wins the "exam of exams". *`\imageframe`, `pisa-2022-ranking.png` (S033); `\sref{WikipediaPISA2026,OECD2023}`.*
37. Assessment-based learning and its critics. *Own text: the good side and the criticisms of meritocracy (S031), and the criticisms of assessment-based education (S034).*
38. National Day Rally 2024. *`\imageframe`, `ndr-2024-pm-wong.png` (S035); `\sref{CNA2024}`, video link in the footline.* Note: play in class; timestamp TODO.
39. Singapore is rethinking the stakes. *`\imageframe`, `exam-stakes-headlines.png` (S036); screenshots enlarged with a short footline ("Headlines: The Straits Times and CNA, January–February 2026; full citations on Sources"); the four articles are `\nocite`d on the Sources frame.* TODO (Clayton): check each article.
40. Curiosity-based learning. *Own text (S037).*
41. Curiosity in the wild. *`\imageframe`, `curiosity-sticks.png` (S038); own photos, no source line.*
42. …and the collection grows. *`\imageframe`, `curiosity-collection.png` (S039); own photos, no source line.*
43. Its critics: "Do we really need stick collections?" *Own text (S040).*
44. Two truths at the same time: the short version. *Own text (S041–S043).* Note: W6 goes deeper: two truths, assessment-based and curiosity-based careers, and why being a nerd about your work matters.
45. Crossing the threshold. *Own text (S053).*
46. From the video: what curiosity does to your brain. *`\imageframe`, `curiosity-video-youtube.png` (screenshot of the YouTube page, supplied by the instructor); `\sref{Makai2026}`, with the URL in the footline citation.* Note: required video, 19 min; show of hands.
47. Open questions from the video: the Part C discussion (15–20 min), straight after the video. Four short, open questions in large type, unnumbered: "What's a question you can't stop wondering about?" "What have you learned that nobody graded? Why did it stick?" "Does AI keep your questions open, or close them too early?" "How would you measure curiosity?" `\sref{Makai2026}` once. The speaker note keeps the findings and figures as reported in the video, with timestamps, the four measures of curiosity for the last question, and the dementia follow-up.
48. From curiosity to a problem-solving craving. Curiosity becomes questions you can't let go of, then a craving to solve a real problem: first your capstone or thesis, then the problems in your career. AI amplifies a curious person (better questions, pushing past AI's first answer, knowing what's worth solving); it only gets an incurious person over the threshold. *New: TikZ pathway curiosity → questions → craving → capstone or thesis → career, with AI drawn as an amplifier on each arrow.*
49. Six dimensions: the wheel in the final order (`course/dimensions.md`), Dim 1 highlighted; "Each comes with a question to ask (next slide)".
50. Six questions to ask: table in the final order; every row formatted the same; the Dimension column reads "1 – Emotional investment" (number, spaced en dash, name), with a hanging indent so a wrapped name aligns after the dash.
51. Dim 1, emotional investment: what drives you to pursue something at all, and which skills you must build yourself. Drive (curiosity, then a craving to solve a real problem); bravery (asking the question before you know the answer); skill formation (what you build because you want it, not because AI can't do it). The evidence this week is the curiosity video (`\sref{Makai2026}`). *New: TikZ gap (what you know, not yet imagined; curiosity between; AI closes it in seconds).*
52. Using AI in this course: answer for everything you submit and disclose = Dim 4; verify = Dim 5; no AI in the oral exam = Dim 1. A last line mentions this week's background reading (`\sref{Economist2026Paperwork}`), not discussed. TODO: one line on its argument once the PDF text is available.
53. How I used AI to build this course: a loop of four cards (plan, build, check, revise); what AI did and what I did; I answer for every slide (Dim 4); "Your proposal's AI-use statement asks the same of you". No repository URL or QR code; the diagram and text use the full frame. Closes Part C at about 10:45 and links forward to Proposal Step 1.

## Part D: Find Your Focus (30 min; frames 54–56)

54. Divider D ("Start Proposal Step 1 with your trio").
55. Your trio: two classmates for the whole term; feedback on every proposal step; peer feedback, not group work; "Pick people who'll push back, not just agree". *New: three-person icon.*
56. Proposal Step 1: What Are You Curious About? Courses so far and favourites; a question you'd explore without a grade; your major's focus (working title); one strength, one thing to improve. About a page, due before W2; "Submit it on eLearn." The note gives the studio timing: 10 min alone, then ~6–7 min of trio feedback each.

## Close (frames 57–59)

57. Before next week (one block): submit Proposal Step 1: What Are You Curious About? on eLearn; read The Economist, "AI firms will soon exhaust most of the internet's data" (Schools brief, 23 July 2024; PDF on eLearn; `\sref{Economist2024Data}`); watch Edan Meyer, "The AI Scaling Problem" (YouTube, with the link; `\sref{Meyer2025}`); bring one or two comments on each. Note: in W2 both are discussed in Part C, the Economist article first, then the Meyer video.
58. Sources: `\printbibliography` (the W2 Economist article and the Meyer video; this week's background Economist article; the CIS brochure; CNA's National Day Rally 2024 video; OECD/PISA; Wikipedia's PISA page; Schlender & Tetzeli; the curiosity video; the four frame-39 articles).
59. `\lastslide`.

## Extras (unprinted, `\iffalse`)

- What IM Build is: a competency snapshot → an AI-assisted advising session → a Competency Map report; Part A walks through it by hand over the semester, one step a week. No in-class activity. *New: three-step flow.* Taken out of Part A (was frame 13); kept in the deck's Extras block.

## Frame Count

| Part | Frames (incl. divider) | Time |
| --- | --- | --- |
| Front | 2 | – |
| A | 19 (two single images and the lab pair) | 20 min |
| B | 10 | 45 instruction, ending on frame 31 (no discussion this week) |
| Break | 1 | 10 min |
| C | 21 (seven single images) | story and video 34–46 ≈ 18 min (incl. the NDR clip); discussion on 47, 15–20 min; close 48–53 ≈ 8 min |
| D | 3 | 30 min |
| Close | 3 | – |
| **Total** | **59** | |
