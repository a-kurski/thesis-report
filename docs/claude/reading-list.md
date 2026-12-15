# What to read yourself

*Written by Claude, 2026-12-15.*
*A selection from [`literature-review.md`](literature-review.md), chosen for the research questions and pipeline in `weekly/wk2-05.md`.*
*Page numbers are pages of the PDFs in `local/papers/`, whose file names start with the bold key.*

Eight papers, and only parts of most of them: about 50 pages, plus Zhu 2013 once you have it.
The order is by how much each one can change your plan.

## The list

| | Paper | Read | Question it answers |
|---:|---|---|---|
| 1 | **Wichmann2016**: [Wichmann & Kada 2016](https://doi.org/10.5194/isprs-annals-iii-3-371-2016) | all 8 pages | Can it be done on roofs? |
| 2 | **Zheng2010**: [Zheng et al. 2010](https://doi.org/10.1145/1833349.1778831) | pp. 1-4 and 6-8 | How do you merge copies? |
| 3 | **Kim2012**: [Kim et al. 2012](https://doi.org/10.1145/2366145.2366157) | pp. 1-5 and 9-10 | What if a house was changed? |
| 4 | **Tuttas2013**: [Tuttas & Stilla 2011](https://doi.org/10.5194/isprsarchives-xxxviii-3-w22-131-2011) | all 6 pages | Can you get windows from the air? |
| 5 | **Ceylan2017**: [Ceylan et al. 2017](https://doi.org/10.1111/cgf.12788) | pp. 1-6 and 11 | How do you make the model parametric? |
| 6 | **Xu2015**: [Xu et al. 2015](https://doi.org/10.3390/rs71215867) | pp. 4-8 | How do you tell "changed" from "not seen"? |
| 7 | **Mitra2013**: [Mitra et al. 2013](https://doi.org/10.1111/cgf.12010) | pp. 3-6, 8-10 and 16-18 | What are the existing approaches? |
| - | [Zhu et al. 2013](https://doi.org/10.1117/12.2031520) | all of it, through the library | Has it been done already? |

Short on time: read 1 to 3, 22 pages.
Only one: read 1.
Zhu 2013 has no number because I could not get it; read it first as soon as it arrives, because it is the closest to your idea and I only know the abstract and some quotes.

## What to look for

**1. Wichmann & Kada 2016.**
Your pipeline in miniature, on dormers instead of houses: find the copies, group them, align them, merge them, model once, put the model back.
Look at how they group (section 6) and at why ICP may only shift.
While reading, ask what breaks if "dormer" becomes "dwelling".
The results are judged by eye, which leaves room for a proper measurement.

**2. Zheng et al. 2010.**
Page 4 explains why stacking the points of all copies helps little, and why they merge planes and edges instead.
Figures 9 and 10 show a scan that looks worse but ends up better, because it has more copies.
Figure 8 varies the number of copies and the noise on made-up 2D data; the same experiment on real houses is the test I suggest in the review.
Skip the formulas on page 5 until you build it.

**3. Kim et al. 2012.**
About office furniture, but it has the clearest answer to extensions: a type has fixed parts, parts that slide, and parts that only some copies have (pp. 3-5).
Read "chair" as "house" and "open drawer" as "rear extension".
The limitations on page 9 matter for terraces: objects that nearly touch are taken for one.

**4. Tuttas & Stilla 2011.**
The one that decides how much LOD3 you can promise (my assessment).
At about 5 points/m² it found all 123 windows on two long, regular facades, but 3 of 7 on the small ones (p. 5).
The scan was flown at an oblique angle of 45 degrees, so check how your own data was flown.

**5. Ceylan et al. 2017.**
Shows how to find out which dimensions the copies share and which differ, which is what a parametric type needs.
Figure 3 has the idea in one picture.
The windows were marked semi-automatically first, and the conclusion names similarities across different buildings as future work.

**6. Xu et al. 2015.**
Compares two flights, but comparing a house with its type is the same task (my inference).
Every point is labelled changed, unchanged or unknown; the third label is the useful one.
Figure 3 shows a new dormer.

**7. Mitra et al. 2013.**
The survey to keep open next to the others.
Section 3 gives the vocabulary, sections 6.1 and 6.2 the two classic ways to find repeats, and section 9 what people use them for.
Skip the mathematics in section 2 unless you need it.

## Read these only when you get there

| When you | Read |
|---|---|
| have no footprints per dwelling and must find the spacing yourself | [Pauly et al. 2008](https://doi.org/10.1145/1399504.1360642), pp. 1-4 and 8-10 |
| want to search for one example roof in the simplest way | [Khoshelham 2007](https://www.isprs.org/proceedings/XXXVI/3-W52/final_papers/Khoshelham_2007.pdf), 5 pages |
| need to describe a roof type, with optional dormers | [Schnabel et al. 2008](http://hdl.handle.net/11025/10920), pp. 4-7 |
| want to group houses across a whole city | [Kerber et al. 2012](https://doi.org/10.1111/j.1467-8659.2012.03226.x), chapters 1, 2 and 4 |
| consider a trained network | [Loiseau et al. 2024](https://doi.org/10.1109/cvpr52733.2024.02633); airborne data, no labels needed, code is public |
| must show that merging only works for truly equal houses | [Wu et al. 2026](https://doi.org/10.48550/arXiv.2603.25985), pp. 5-7 |
| make slopes and ridges exactly equal at the end | [Meidow 2026](https://doi.org/10.5194/isprs-annals-xi-2-2026-313-2026), 8 pages |

## What you can leave alone

I rated 91 papers in [`literature-notes.md`](literature-notes.md) as low; skip those.
In `docs/literature.md` you can pass over four whole topics for now, because I rated none of the papers I read there as high: model-based detection and pose voting, multi-instance registration, bin picking, and repeated patterns in images.
The one exception is Khoshelham 2007 in the table above.
The review takes what is useful from the rest.
