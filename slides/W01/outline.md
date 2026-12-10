# W01 Outline: Why We're Here

Week 1 · Thursday 14 January 2027 · SOSS/CIS Classroom 3-2. Theme: "Why we're here: motivation, methods and human curiosity". 60 frames.

Sources: `course/weeks/W01/README.md`, `course/outline/INTS101_Course_Outline.tex`, `course/dimensions.md`, `course/references.bib`. Visual sources: **own** (Clayton's photos, INTS701 decks and COR3001 lecture text), **recreate** (an idea redrawn from scratch in TikZ), **new** (built here), **screenshot** (a public page, credited in the footline). Single-image frames use `\imageframe`. Every figure is logged in `figures/SOURCES.md`. Sources are cited per frame with `\sref` (footline) and listed on the Sources frame.

Preparation (any time before class): skim the course outline on eLearn; watch the curiosity video (this week's only preparation) and note one or two comments or questions on it. No Part B reading or video. No optional reading this week.

W1 contains nothing from the previous offering of INTS101. Pielke's four roles and the Delaney Clause case are shelved in `background-work/shelf/pielke-delaney/` (possible W2 or W3).

## Timing

| Block | Frames | Time |
| --- | --- | --- |
| Front | 1–2 | before 9:00 |
| Part A: Welcome and Why the BIS | 3–20 (18 frames incl. divider; three are single images) | 9:00–9:20, 20 min |
| Part B: The Research Toolkit | 21 divider; instruction 22–30 (26–30 the core); takeaway 31 | 9:20–10:05, instruction only |
| Break | 32 | 10:05–10:15 |
| Part C: Curiosity, Assessment and AI | 33 divider; the story and the video 34–46 (about 18 min, including the NDR clip); discussion on 47 (15–20 min, straight after the video); then 48–53 (about 8 min: the craving pathway, the dimensions, the AI rules and how I used AI); ends on 53 | 10:15–11:00 |
| Part D: Find Your Focus | 54–57 | 11:00–11:30 |
| Close | 58–60 | by 11:30 |

No Part B discussion this week: Part B sets out the semester and why we create evidence.

## Front (2 frames)

1. Cover: Week 1; "Why We're Here: Motivation, Methods and Human Curiosity".
2. Agenda. Already done (no time slot: students can prepare any time): skim the course outline on eLearn; watch the curiosity video (this week's only preparation) and note one or two comments or questions on it. Today: A Welcome and Why the BIS – 20; B The Research Toolkit – 45; Break – 10; C Curiosity, Assessment and AI – 45; D Find Your Focus – 30.

## Part A: Welcome and Why the BIS (20 min; frames 3–20)

3. Divider A: Welcome and Why the BIS.
4. A little bit about me: headshot and career timeline with flags. *Own (INTS701).*
5. A little bit about me: family. *`\imageframe`, `family-collage.png`; own photos; no source line.*
6. When I first came to Singapore (2009). *`\imageframe`, `singapore-2009.png`; own photos (2009, NUS School of Design and Environment); no source line.*
7. Building and Urban Data Science Lab. *`\imageframe`, `lab-site.png` (the lab website), no source line. `lab-members.jpg` stays in `figures/`, unused.*
8. Getting to know you: your turn. *Poll QR only (`\qrTBA`).*
9. Why the BIS: my path as an individualised major. *New: Venn.*
10. Where you're heading: two tracks. *New; `\sref{CIS2026}`.*
11. What each track produces. *New; `\sref{CIS2026}`.*
12. Where INTS101 sits (36 CUs). *New; `\sref{CIS2026}`.*
13. The quote: Jobs to Cook. *New: block quote with matching large grey opening and closing marks; attribution on its own line, right-aligned: "— Steve Jobs, to Tim Cook", `\sref{Schlender2015}`.*
14. Intrinsic vs extrinsic: which lasts? *New: spectrum.*
15. The Semester: Exploring and Utilising Knowledge (W1–7). Week labels: W1 Why We're Here, W2 What Counts as Knowledge, W3 What You Bring, W4 Numbers in the Real World, W5 Words and Meaning, W6 Rigour and Trust, W7 The AI Debate. Each week's note wraps in its own column (`\scriptsize`); W7's badge is an "All six" pill. *New: timeline.*
16. The Semester: Creating Knowledge (W9–13). W10 reads "Designing your degree and proposal, and back to curiosity" (P5; consultations; last in-person class). Notes wrap in their own columns: W10 "full draft, trio review; last in-person class", W11 "proposal + P6 video pitch due", W12–13 "small groups, no devices or AI". *New: timeline.*
17. Every class: Parts A–D. *New: blocks.*
18. How you prepare: required vs optional; ~30 min instruction, then comments and takeaway. The reading and video sit in their own column under the "Before class (flipped slot)" label; both arrows end on the comments box's left edge. *New: flow.*
19. Two projects. *New: lanes.*
20. How you're graded. *From the course outline.*

## Part B: The Research Toolkit (45 min; frames 21–31)

Instruction only. No Part B discussion this week: Part B sets out the semester and why we create evidence. Frames 26–30 are the core.

21. Divider B.
22. Part B this semester: the roadmap; the W1 card reads "The toolkit and why we create evidence". *New: week cards with fixed heights; titles `\small\bfseries`, never hyphenated; tool lines `\scriptsize` from a fixed position; W10 shortened to "Combining methods".*
23. One question, many methods: "How does Singapore's hot, humid climate affect the people who live here?" Economist: productivity, power bills; sociologist: who is exposed (outdoor workers, older residents); data scientist: sensors and satellites, mapped street by street; historian: how housing and land use changed the city's heat. *New: fan-out.*
24. The toolkit map. *New: range chart; `\srefnote` (my placement, not a ranking).*
25. What counts as evidence. *New: label grid.*
26. Why we create evidence: two purposes, adding to the body of knowledge (Research Track → senior thesis) and informing decisions (Professional Track → capstone). *New: two columns in the track colours of frames 10–11.*
27. Evidence for knowledge: the research path. Question → what's known and the gap → method → new evidence → peer review → the body of knowledge grows. What counts: rigour, transparency, a genuine contribution. *New: cycle of six boxes round a rounded rectangle (two rows, about 1 cm apart), with an arrow between each pair and back to the start; "What counts" in its own column.* TODO: one example from my own published research.
28. Evidence for decisions: the business case. A decision to make → options → evidence that's good enough and on time → costs, benefits and risks → a recommendation → action. What counts: relevance, timeliness, the cost of being wrong. *New: numbered left-to-right flow in two rows.* TODO: one example from industry or practice.
29. Same question, two purposes: "How does Singapore's hot, humid climate affect the people who live here?" as a senior thesis ("How do heat and humidity shape how older residents use public space?" months to years; peer review) and as a capstone with a partner ("Should the town council add shade to this estate's walkways?" weeks; a recommendation). What changes: audience, standard of proof, timeline, output. *New: side-by-side table.*
30. From the world's evidence to AI's predictions: every study, report, dataset and business case joins the world's record; AI models learn from that record to make predictions about how to solve problems, so AI is only as good as the evidence people created. Speaker note: the bridge to Part C's divider subtitle. *New: source icons feed a model box, which outputs predictions.*
31. Takeaway (~3 min): "Researchers create evidence to add to what we know; professionals use evidence to decide; AI draws on both."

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
39. Singapore is rethinking the stakes. *`\imageframe`, `exam-stakes-headlines.png` (S036); all four articles in the footline.* TODO (Clayton): check each article.
40. Curiosity-based learning. *Own text (S037).*
41. Curiosity in the wild. *`\imageframe`, `curiosity-sticks.png` (S038); own photos, no source line.*
42. …and the collection grows. *`\imageframe`, `curiosity-collection.png` (S039); own photos, no source line.*
43. Its critics: "Do we really need stick collections?" *Own text (S040).*
44. Two truths at the same time: the short version. *Own text (S041–S043).* Note: W10 goes deeper.
45. Crossing the threshold. *Own text (S053).*
46. From the video: what curiosity does to your brain. *`\imageframe`, `curiosity-video-youtube.png` (screenshot of the YouTube page, supplied by the instructor); `\sref{Makai2026}`, with the URL in the footline citation.* Note: required video, 19 min; show of hands.
47. Open questions from the video: the Part C discussion (15–20 min), straight after the video. Six numbered questions (the gap; learning without a grade; a class that opens with a mystery; does AI keep your question open; the four measures of curiosity; Da Vinci's method with AI), `\sref{Makai2026}` once. No timestamps or findings on the slide; the speaker note keeps the findings and figures as reported in the video, with timestamps, and the dementia follow-up.
48. From curiosity to a problem-solving craving. Curiosity becomes questions you can't let go of, then a craving to solve a real problem: first your capstone or thesis, then the problems in your career. AI amplifies a curious person (better questions, pushing past AI's first answer, knowing what's worth solving); it only gets an incurious person over the threshold. *New: TikZ pathway curiosity → questions → craving → capstone or thesis → career, with AI drawn as an amplifier on each arrow.*
49. Six dimensions: the wheel in the final order (`course/dimensions.md`), Dim 1 highlighted; "Each comes with a question to ask (next slide)".
50. Six questions to ask: table in the final order; every row formatted the same.
51. Dim 1, emotional investment: what drives you to pursue something at all, and which skills you must build yourself. Drive (curiosity, then a craving to solve a real problem); bravery (asking the question before you know the answer); skill formation (what you build because you want it, not because AI can't do it). The evidence this week is the curiosity video (`\sref{Makai2026}`). *New: TikZ gap (what you know, not yet imagined; curiosity between; AI closes it in seconds).*
52. Using AI in this course: answer for everything you submit and disclose = Dim 4; verify = Dim 5; no AI in the oral exam = Dim 1.
53. How I used AI to build this course: a loop of four cards (plan, build, check, revise); what AI did and what I did; I answer for every slide (Dim 4); "Your proposal's AI-use statement asks the same of you"; the repository URL and a QR code. Closes Part C at about 10:45 and links forward to P1. Note: TODO before W1, the repository must be public or the link won't open.

## Part D: Find Your Focus (30 min; frames 54–57)

54. Divider D ("Start your proposal with your trio").
55. Your trio. *New: three-person icon.*
56. P1: What are you curious about? Courses so far and favourites; a question you'd explore without a grade; your major's focus (working title); one strength, one thing to improve. About a page, due before W2.
57. Studio rhythm: 10 min alone, then ~6–7 min feedback each. *New: timeline.*

## Close (frames 58–60)

58. Before next week: P1; Autor (2014) (`\sref{Autor2014}`); the paradigms video (`\linkTBA{Video}`).
59. Sources: `\printbibliography` (Autor; the CIS brochure; CNA's National Day Rally 2024 video; OECD/PISA; Wikipedia's PISA page; Schlender & Tetzeli; the curiosity video; the four frame-39 articles).
60. `\lastslide`.

## Frame Count

| Part | Frames (incl. divider) | Time |
| --- | --- | --- |
| Front | 2 | – |
| A | 18 (three single images) | 20 min |
| B | 11 | 45 instruction (no discussion this week) |
| Break | 1 | 10 min |
| C | 21 (seven single images) | story and video 34–46 ≈ 18 min (incl. the NDR clip); discussion on 47, 15–20 min; 48–53 ≈ 8 min |
| D | 4 | 30 min |
| Close | 3 | – |
| **Total** | **60** | |
