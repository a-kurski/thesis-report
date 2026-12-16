# Useful papers from other fields

*Written by Claude, 2026-12-16.*
*Papers that are not about buildings but solve a problem you also have, with the emphasis on finding patterns.*
*Page numbers are pages of the PDFs in `local/papers/`, unless stated otherwise.*
*How to apply a paper to dwellings is always my inference; none of these papers mentions terraces.*

Kim 2012 (furniture) and Mitra 2013 (shapes in general) are from other fields too, but they are already in [`reading-list.md`](reading-list.md).
Papers marked **new** are not in `docs/literature.md`; I found them for this overview.

## Start with these

| | Paper | Field | Read | What to borrow |
|---:|---|---|---|---|
| 1 | [Benson 1999](https://doi.org/10.1093/nar/27.2.573) **new** | DNA | pp. 1-5, of 8 | Finding near-copies that stand directly next to each other |
| 2 | [Castaño-Díez & Zanetti 2019](https://doi.org/10.1016/j.sbi.2019.05.011) **new** | electron microscopy | pp. 1-6, of 8 | The whole route from finding copies to checking the merged model |
| 3 | [Yeh 2016](https://doi.org/10.1109/icdm.2016.0179) **new** | time series | pp. 1-3 and 8-9, of 10 | Finding repeats, odd ones out and boundaries along a line |
| 4 | [Stagg 2014](https://doi.org/10.1016/j.jsb.2013.12.010) **new** | electron microscopy | introduction, results, Figs 2 and 5 | Plotting sharpness against the number of copies |
| 5 | [Scheres & Chen 2012](https://doi.org/10.1038/nmeth.2115) **new** | electron microscopy | all 2 pages | Checking a merged model without a reference |
| 6 | [Abbeloos 2017](https://doi.org/10.1109/3dv.2017.00056) | robotics | pp. 1-4 and 7, of 9 | Finding and merging copies within one scan, without an example |

Short on time: read 1 and 5.
Stagg 2014 and Scheres & Chen 2012 are free to read in a browser at PubMed Central ([Stagg](https://pmc.ncbi.nlm.nih.gov/articles/PMC4001718/), [Scheres & Chen](https://pmc.ncbi.nlm.nih.gov/articles/PMC4912033/)); they are not in `local/papers/`.

## What to borrow

**Benson 1999: a terrace is a tandem repeat.**
A tandem repeat is a piece of DNA that occurs several times in a row, where each copy has since changed a little on its own.
That is a row of houses with later extensions.
The method needs neither the pattern nor its length: it looks for small matches at a common distance, and lets that distance vary a little.
Three rules carry over directly:

- the matches must be spread over the whole unit, otherwise it is not a row of copies but one detail that occurs twice (pp. 3-4);
- the basic length may also be reported at two or three times its size, and the shortest is not always the best (p. 5), which is the "one dwelling or two" problem;
- the typical copy is made by majority vote, and all copies are then compared with it again (p. 5).

Borrow the reasoning, not the program: it works on letters, not on heights.

**Castaño-Díez & Zanetti 2019: your pipeline, in a field that has done it for years.**
Many weak and incomplete copies of one molecule are found, aligned, merged, sorted into types and checked.
Each copy is seen from a limited range of directions, much like a facade that is only scanned from one side.
Two ideas stand out:

- when the copies sit on a known structure, place candidates along it and let the alignment correct them; if they then settle into a regular pattern, the alignment is right (Fig. 3 on p. 4; p. 6);
- align on one part only, and look at what lies outside that part: if it becomes sharp as well, the copies are real; if everything stops at the edge of that part, you only got your own example back (same places).

For a row: align on the main roof, then see whether the dormers and chimneys become sharp too.

**Yeh 2016: turn the row into one line of numbers first.**
For every position on a line, the method gives the distance to the most similar stretch elsewhere.
Low values are repeats, and high values are stretches that occur nowhere else, which could be extensions (unless two houses have the same one).
It also counts how many links between similar stretches pass over each position; where few do, one kind of pattern ends and another begins (p. 9), which could mark the edge of a building project.
The only setting is the length of the stretch, which could be the dwelling width.
You could try it on the roof height every 10 cm along a street, before doing anything in 3D.
Two warnings: the length is fixed, and every stretch is scaled to the same mean and spread, so height differences disappear and flat stretches may turn into noise (last part my inference).

**Stagg 2014: the curve I suggested for your test is standard there.**
Merge random subsets of growing size and plot the sharpness against the logarithm of the number of copies: the points form a straight line.
The shape tells what is wrong.
In their tests, copies turned at random moved the line down without changing its slope, while small shifts made it flatter (Fig. 2).
Quality counts too: 7,727 selected copies gave a sharper result than 8,313 random ones, but all 29,024 together were still the best (Fig. 5).
They need thousands of copies and you will have tens, so expect a rougher curve.

**Scheres & Chen 2012: split the copies in two halves.**
Align and merge each half on its own, and compare the two results.
With one shared model the reported resolution was 4.6 Å, while the truth was 7.8 Å; with two separate halves the figure was realistic, and the result was never worse.
So you can estimate the accuracy of a merged dwelling without a dense reference scan.
It does not show errors that both halves share, such as a side that no flight line saw (my inference).

**Abbeloos 2017: the closest match in robotics.**
It finds two to nine copies of an unknown object in one image with depth, merges them, and uses the merged model to find the rest.
Figure 6a (p. 7) is the one to remember: three identical ducks side by side became a model of two neighbouring ducks.
It needs colour to find matching points, which an airborne scan may not have.

## Also useful

Read these when you get to the step in question.

| Step | Paper | Field | What it offers |
|---|---|---|---|
| finding copies | [Shin 2010](https://doi.org/10.1109/robot.2010.5509914) | robotics | accept a repeat only if at least two connected parts match, because single planes match everything |
| | [Lipman 2010](https://doi.org/10.1145/1833349.1778840) | shape analysis | linked two barely scanned cars in an airborne scan to the rest of their row |
| | [Rice 2023](https://doi.org/10.1038/s41592-023-01878-z) | electron microscopy | train on simulated scans of many types, then look for groups of equal ones |
| describing a row | [Liu 2004](https://doi.org/10.1109/tpami.2004.1262332), pp. 4-5 | images | the only seven ways in which a strip can repeat, with and without mirroring |
| dividing a row | [Aldoma 2012a](https://doi.org/10.1007/978-3-642-33712-3_37) | robotics | judge all candidates together, so that they do not overlap and leave nothing unexplained |
| deciding what is equal | [Li 2010](https://doi.org/10.1016/j.cad.2009.10.001) | CAD | let the data set the tolerance |
| merging copies | [Kil 2006](https://doi.org/10.2312/SPBG/SPBG06/009-015) **new** | laser scanning of small objects | about 100 sparse scans of one object give detail that no single scan shows |
| | [Evangelidis & Horaud 2018](https://doi.org/10.1109/tpami.2017.2717829) **new** | computer vision | align all copies at once, without choosing one as the example |
| | [Hamdi-Cherif 2017](https://doi.org/10.1111/cgf.13216) | surface scanning | details that occur often become sharp, rare ones are lost |
| scoring | [Bregier 2017](https://doi.org/10.1109/iccvw.2017.258) | bin picking | a fair score when an object looks the same after turning it |

Kil 2006 deserves a closer look if you want to predict the gain.
Their output grid was about four times finer than one scan.
By counting points alone 16 scans would do for that (my arithmetic), but they used 90 to 146, and the noise fell fast at first and slowly after that (p. 4).
By the same counting, ten dwellings at 10 points/m² add up to 100 points/m², so points 10 cm apart instead of about 30 cm.
They also warn that merging does not remove errors that occur in every scan.

## What this adds to the plan

1. **Look for the pattern in one dimension first.**
   A height profile along the row is cheap, and both Benson 1999 and Yeh 2016 are made for that kind of data.
2. **Check the merged model with two halves**, next to the comparison with a dense scan that I suggested in [`literature-review.md`](literature-review.md).
3. **Keep part of the roof out of the alignment**, and use it to test whether the copies are real.
   [Henderson 2013](https://doi.org/10.1073/pnas.1314449110) explains why this matters: searching pure noise with an example gives you the example back.

## How far to trust this

- I searched a handful of fields that seemed promising, not all of them, so there may be more.
- I read the text of every paper above, with two limits: Stagg 2014 and Scheres & Chen 2012 without their figures and supplements, and of Henderson 2013 only the abstract and an automatic summary.
- The other five new papers are in `local/papers/`, and all new ones have an entry at the end of [`literature-notes.md`](literature-notes.md).
