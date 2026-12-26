# Finding repeated buildings in point clouds: literature review

*Written by Claude. 2026-12-15. Based on 173 papers read in full: 163 of the 212 in [`docs/literature.md`](../literature.md) and 10 others. The remaining 49 have no free PDF that I could download.*
*Every paper has a short note in [`literature-notes.md`](literature-notes.md); the PDFs are in `local/papers/`, which git ignores.*
*"My inference" marks a conclusion that is mine and not the paper's.*
*Added on 2026-12-16: [`other-fields.md`](other-fields.md), on useful papers from outside the building domain.*
*Added on 2026-12-23: [Nan 2015](https://doi.org/10.1111/cgf.12554), with what follows from it in [`leads-nan2015.md`](leads-nan2015.md).*
*Added on 2026-12-26: [Peethambaran & Wang 2017](https://doi.org/10.1111/cgf.13097) and [Becker & Haala 2009](https://www.isprs.org/proceedings/XXXVIII/3-W4/pub/CMRT09_Becker_Haala.pdf), with what follows from them in [`leads-peethambaran2017.md`](leads-peethambaran2017.md).*

## In short

- **Your central idea has been published, but hardly tested.**
  [Zhu 2013](https://doi.org/10.1117/12.2031520) align the roofs of similar houses in a neighbourhood, at about 5 points/m², and find small roof parts in the merged points.
  [Wichmann & Kada 2016](https://doi.org/10.5194/isprs-annals-iii-3-371-2016) do the same with the dormers of one building, at 1.5 to 6 points/m².
  `docs/literature.md` lists neither paper.
- **I found no paper that measures how much merging helps for buildings.**
  Rows of touching dwellings, walls, and keeping the differences between copies also look open.
- **Merging helps on two conditions.**
  The copies must really be the same, and they must be aligned well.
  In [Wu 2026](https://doi.org/10.48550/arXiv.2603.25985), merging with a merely similar object raised the error from 3.3 to 4.8 cm.
- **Most methods throw extensions away.**
  They treat whatever differs between copies as an error.
  [Kim 2012](https://doi.org/10.1145/2366145.2366157), [Ceylan 2017](https://doi.org/10.1111/cgf.12788) and [Xu 2015](https://doi.org/10.3390/rs71215867) each show a way to keep a difference.
- **A flat roof plane proves nothing.**
  A plane fits any other plane in many positions.
  Ridges, height steps, dormers and chimneys tell the copies apart and fix their position.
- **Copies that touch are where many methods fail, and in a terrace all copies touch.**
  Footprints per dwelling would solve this step, and also give the width and the direction (my inference).
- **Facade detail from the air is borderline.**
  [Tuttas 2011](https://doi.org/10.5194/isprsarchives-xxxviii-3-w22-131-2011) needed at least four windows in a row, at about 5 points/m² on the facade, and did poorly on small facades.

## Read these first

In this order.

| Paper | Pages | Useful for | Why |
|---|---:|---|---|
| [Zhu 2013](https://doi.org/10.1117/12.2031520) | ? | merging whole houses | The closest to your idea. No free PDF, so get it through the library; I only saw the abstract and quoted passages. |
| [Wichmann & Kada 2016](https://doi.org/10.5194/isprs-annals-iii-3-371-2016) | 8 | merging in airborne data | The whole recipe on one building: find, group, align, merge, model, put back. |
| [Zheng 2010](https://doi.org/10.1145/1833349.1778831) | 9 | merging copies | Why stacking the points is not enough, and how to merge planes and edges instead (street-level scans). |
| [Kim 2012](https://doi.org/10.1145/2366145.2366157) | 11 | extensions | Stores a type together with the parts that may change length and the parts that only some copies have. |
| [Nan 2015](https://doi.org/10.1111/cgf.12554) | 12 | LOD3 detail | Places 3D templates of windows and doors on coarse models, and reuses them on other buildings in the same style (street-level photos). |
| [Ceylan 2017](https://doi.org/10.1111/cgf.12788) | 13 | a type with parameters | Works out which dimensions the copies share and which differ. |
| [Mitra 2013](https://doi.org/10.1111/cgf.12010) | 23 | everything | Survey. Explains the vocabulary and the three steps behind almost every other paper here. |
| [Pauly 2008](https://doi.org/10.1145/1399504.1360642) | 11 | finding repeats | Finds elements at regular spacing; a terrace with equal plot widths is its simplest case. |
| [Kerber 2012](https://doi.org/10.1111/j.1467-8659.2012.03226.x) | 37 | same building project | Finds the same element across a whole city of street-level scans. |
| [Loiseau 2024](https://doi.org/10.1109/cvpr52733.2024.02633) | 11 | finding repeats | Finds repeated shapes in French national airborne data (at least 20 points/m²) without labels; code and data are public. Its shapes are stretched to fit, so they stand for "a house", not for "this type of house". |
| [Schnabel 2008](http://hdl.handle.net/11025/10920) | 8 | roofs | Describes a building as connected planes and searches for a given arrangement, such as a roof with a dormer. |
| [Tuttas 2011](https://doi.org/10.5194/isprsarchives-xxxviii-3-w22-131-2011) | 6 | walls | Shows what airborne data can and cannot recover of a facade. |
| [Becker & Haala 2009](https://www.isprs.org/proceedings/XXXVIII/3-W4/pub/CMRT09_Becker_Haala.pdf) | 6 | walls | Learns the pattern of a facade where the scan is dense, and fills in the rest, also on other buildings in the same style (street-level scans). |
| [Wu 2026](https://doi.org/10.48550/arXiv.2603.25985) | 10 | merging copies | Measures when merging helps and when it does harm, on indoor objects. |

If you only have time for three, take [Wichmann & Kada 2016](https://doi.org/10.5194/isprs-annals-iii-3-371-2016), [Zheng 2010](https://doi.org/10.1145/1833349.1778831) and [Kim 2012](https://doi.org/10.1145/2366145.2366157): 28 pages together.
Keep [Mitra 2013](https://doi.org/10.1111/cgf.12010) for looking things up.

Worth reading next:

- on merging: [Bokeloh 2009](https://doi.org/10.1111/j.1467-8659.2009.01410.x), [Demir 2015b](https://doi.org/10.1109/iccv.2015.248), [Aijazi 2014](https://doi.org/10.5194/isprsannals-ii-3-1-2014), [Violante 2025](https://doi.org/10.1145/3721238.3730727);
- on finding repeats: [Shin 2010](https://doi.org/10.1109/robot.2010.5509914), [Friedman 2012](https://doi.org/10.1007/s11263-012-0575-y), [Shen 2011](https://doi.org/10.1145/2024156.2024218), [Abbeloos 2017](https://doi.org/10.1109/3dv.2017.00056), [Oude Elberink 2014](https://doi.org/10.5194/isprsarchives-xl-3-239-2014);
- on searching for one known roof in the simplest way: [Khoshelham 2007](https://www.isprs.org/proceedings/XXXVI/3-W52/final_papers/Khoshelham_2007.pdf), 5 pages, from TU Delft;
- on describing a type: [Wang 2011](https://doi.org/10.1111/j.1467-8659.2011.01885.x), [Bokeloh 2010](https://doi.org/10.1145/1833349.1778841), [Li 2010](https://doi.org/10.1016/j.cad.2009.10.001), [Demir 2015a](https://doi.org/10.1145/2766923);
- on finding extensions: [Xu 2015](https://doi.org/10.3390/rs71215867);
- on making nearly equal sizes exactly equal: [Li 2011a](https://doi.org/10.1145/1964921.1964947), [Meidow 2026](https://doi.org/10.5194/isprs-annals-xi-2-2026-313-2026);
- on dividing a row into dwellings: [Aldoma 2012a](https://doi.org/10.1007/978-3-642-33712-3_37);
- on repairing a badly scanned storey with the best one: [Peethambaran & Wang 2017](https://doi.org/10.1111/cgf.13097), pp. 6-7;
- on storing equal shapes once: [Vonthron 2018](https://doi.org/10.1186/s40327-018-0061-x).

The notes file rates every paper as high, medium or low, so that you can skip the low ones.

## Surveys

None of these covers repetition between buildings in airborne data (my reading).

- [Mitra 2013](https://doi.org/10.1111/cgf.12010), *Symmetry in 3D geometry*: **the one to read.**
  It covers every way of finding repeats within one shape up to 2012, and states your idea in so many words: symmetric parts are repeated measurements of the same geometry (p. 16 of the version in `local/papers/`).
  It also warns that finding them reliably is the hard part when the data is badly undersampled.
- [Musialski 2013](https://doi.org/10.1111/cgf.12077), *A survey of urban reconstruction*: not in `docs/literature.md`.
  Covers reconstruction from photographs and laser scans up to 2013; section 4.2 lists the work on repetition in facades.
- [Mitra 2013b](https://www.staff.uni-mainz.de/wandm/papers/StructureAwareShapeProcessing_eg13.pdf), *Structure-aware shape processing*: not in `docs/literature.md`.
  Useful for the question of how to make the result parametric: a structured model is parts, parameters and relations.
  Copies that can be swapped are something else than copies placed in a regular pattern; an estate has the first, a single terrace may have both (last part my inference).
- [Yang 2024](https://doi.org/10.48550/arXiv.2412.13735), *3D registration in 30 years*: section 7.4 is the overview of methods that find all copies of a known object; sections 5 and 6 cover aligning many scans of one object, the same task as merging the copies of a dwelling (last part my inference).
- [Guo 2014](https://doi.org/10.1109/tpami.2014.2316828): recognising known objects by local features; only for the step of matching a template to a scan.
- [Owusu 2026](https://doi.org/10.48550/arXiv.2608.23845): counting objects; only for its argument that a correct count proves little, so detection should be scored per object and by position.
- [Liu 2010](https://doi.org/10.1561/0600000008), *Computational symmetry*: only available as a paid book, so not read.
- [Sipiran 2025](https://doi.org/10.1109/sibgrapi67909.2025.11223488), *Symmetry shape analysis*: a 2025 survey of symmetry detection that I found while searching; no free PDF found.

## Important papers outside `docs/literature.md`

I found these while testing whether the idea is really new, except Nan 2015 and Peethambaran & Wang 2017, which Artemi pointed out, and Becker & Haala 2009, which came from the trail of the latter.

| Paper | Why it matters | Read |
|---|---|---|
| [Zhu 2013](https://doi.org/10.1117/12.2031520) | Merges the roofs of similar houses and averages their dimensions. | abstract and quotes |
| [Wichmann & Kada 2016](https://doi.org/10.5194/isprs-annals-iii-3-371-2016) | Merges similar dormers on one building; also section 6.2 of the thesis [Wichmann 2018](https://doi.org/10.14279/depositonce-6803). | yes |
| [Ceylan 2017](https://doi.org/10.1111/cgf.12788) | Separates the dimensions that copies share from those that differ. | yes |
| [Xu 2015](https://doi.org/10.3390/rs71215867) | Finds changes between two flights, such as new dormers; from ITC. | yes |
| [Nan 2015](https://doi.org/10.1111/cgf.12554) | Adds facade detail to coarse models with templates, assuming that buildings by the same developer share their elements; chooses all copies at once. | yes |
| [Peethambaran & Wang 2017](https://doi.org/10.1111/cgf.13097) | Cuts hand-made window templates into coarse models with the help of street-level scans; overwrites badly scanned storeys with the best one. | yes |
| [Becker & Haala 2009](https://www.isprs.org/proceedings/XXXVIII/3-W4/pub/CMRT09_Becker_Haala.pdf) | Learns a facade's pattern from its well-scanned part and applies it to the rest and to buildings without any scan. | yes |
| [Meidow 2026](https://doi.org/10.5194/isprs-annals-xi-2-2026-313-2026) | Makes equal slopes and level ridges exact, at about 20 points/m²; calls dormers a problem because too few points are available. | yes |
| [Min 2022](https://doi.org/10.3390/rs14081900) | Fills holes in a facade with points from another storey. | yes |
| [Lu 2024](https://doi.org/10.1111/cgf.15238) | Groups similar buildings in a city point cloud and stores one per group, to save space. | abstract |
| [Fan 2017](https://doi.org/10.1080/17538947.2016.1252433), [Dehbi 2016](https://doi.org/10.1111/tgis.12177) | Find repeated parts in footprints alone. | abstract |

## What the approaches have in common

### 1. Propose cheaply, then check on the points

Almost every method first makes a rough list of possible matches from something cheap, and then checks each one on the actual points, usually with ICP ([Mitra 2013](https://doi.org/10.1111/cgf.12010); [Berner 2008](https://doi.org/10.2312/VG/VG-PBG08/001-008); [Bokeloh 2009](https://doi.org/10.1111/j.1467-8659.2009.01410.x); [Shin 2010](https://doi.org/10.1109/robot.2010.5509914); [Patterson 2008](https://doi.org/10.1007/978-3-540-88693-8_41); [Kobsik 2023](https://doi.org/10.48550/arXiv.2312.08230)).
The cheap part can be a vote for the movement between two places, a short description of the shape, a spacing read from a signal, or an example picked by the user.
Comparing short descriptions is what makes large areas possible: [Kobsik 2023](https://doi.org/10.48550/arXiv.2312.08230) needed 54 seconds for 5,000 patches, against about 48 hours of aligning every pair.

Neither step works well alone.
In [Lin 2024](https://doi.org/10.1109/cvpr52733.2024.02636) the rough step scored 78%, the fine step 40%, and both together 85%.

A good fit is not proof either, because fine alignment makes wrong candidates fit as well ([Aldoma 2012a](https://doi.org/10.1007/978-3-642-33712-3_37)).
Measure the leftover distance in both directions: measured in one direction, a wall without a doorway could replace a wall with one ([Figueiredo 2023](https://doi.org/10.1016/j.cag.2023.08.018)).
A dormer would get lost in the same way (my inference).

### 2. There are three things to look for

| Look for | Works when | Fails when | Papers |
|---|---|---|---|
| the spacing | copies lie at regular distances, even with holes and poor data | spacing varies, or there are too few copies | [Pauly 2008](https://doi.org/10.1145/1399504.1360642), [Friedman 2012](https://doi.org/10.1007/s11263-012-0575-y), [Mesolongitis 2012](https://doi.org/10.1109/cvprw.2012.6238910), [Previtali 2013](https://doi.org/10.5194/isprsannals-II-5-W2-241-2013), [Tuttas 2011](https://doi.org/10.5194/isprsarchives-xxxviii-3-w22-131-2011), [Srinivasan 2015](https://doi.org/10.5244/c.29.136) |
| the copies | shapes are distinctive; the arrangement does not matter | the shape is plain, or there are too few points to describe it | [Zhu 2013](https://doi.org/10.1117/12.2031520), [Bokeloh 2009](https://doi.org/10.1111/j.1467-8659.2009.01410.x), [Li 2015](https://doi.org/10.1109/3dv.2015.55), [Kerber 2012](https://doi.org/10.1111/j.1467-8659.2012.03226.x), [Shin 2010](https://doi.org/10.1109/robot.2010.5509914), [Abbeloos 2017](https://doi.org/10.1109/3dv.2017.00056), [Demir 2015b](https://doi.org/10.1109/iccv.2015.248) |
| the cuts between copies | copies adjoin, as in a row | the first cut is wrong | [Shen 2011](https://doi.org/10.1145/2024156.2024218), [Bokeloh 2010](https://doi.org/10.1145/1833349.1778841), [Previtali 2019](https://doi.org/10.5194/isprs-archives-xlii-2-w9-631-2019) |

A fourth, practical route is to let a person point at one example ([Oude Elberink 2014](https://doi.org/10.5194/isprsarchives-xl-3-239-2014); [Sunkel 2013](https://doi.org/10.1111/cgf.12040); [Zheng 2010](https://doi.org/10.1145/1833349.1778831)).
An example taken from the same scan already has the right point density and viewing direction ([Oude Elberink 2014](https://doi.org/10.5194/isprsarchives-xl-3-239-2014)).

### 3. The spacing finds the neighbour, not where a dwelling begins

All copies look alike, so likeness cannot tell which one comes next; only agreement on the step can ([Hays 2006](https://doi.org/10.1007/11744047_40); [Park 2009](https://doi.org/10.1109/tpami.2009.73)).
A plain surface matches at any step, so [Wu 2010](https://doi.org/10.1007/978-3-642-15552-9_11) accepts a step only if the facade does not fit just as well at half or a third of it.

Where a unit begins does not follow from the pattern ([Liu 2004](https://doi.org/10.1109/tpami.2004.1262332); [Mitra 2010](https://doi.org/10.1007/978-3-642-15558-1_29)), and two units together repeat as well ([Leung 1996](https://doi.org/10.1007/bfb0015565); [Abbeloos 2017](https://doi.org/10.1109/3dv.2017.00056)).
In a terrace with mirrored pairs the pair would come out as the unit, so party walls or footprints have to settle it (my inference).

### 4. Flat surfaces are no evidence; edges and details are

A plane can slide along itself and still fit, so it cannot fix a position ([Mitra 2013](https://doi.org/10.1111/cgf.12010) calls this slippage).
When [Shin 2010](https://doi.org/10.1109/robot.2010.5509914) allowed objects made of a single surface, precision fell from 98 to 51%.
Adding edges to the matching raised the score of two very flat parts from 15 to 23% and from 24 to 37% ([Drost 2017](https://doi.org/10.1109/iccvw.2017.257)).

Objects that are almost symmetric can only be turned the right way by the one detail that breaks the symmetry ([Corsia 2020](https://doi.org/10.5194/isprs-archives-xliii-b2-2020-391-2020)).
On a gabled roof that would be a dormer or a chimney (my inference).

Edges have a weak side too: long straight ones confuse the search for mirror symmetry ([Hruda 2023](https://doi.org/10.5220/0011622200003417)), which would concern ridges and eaves (my inference).

### 5. Copies that touch are the weak spot

Methods that separate objects by the space between them join copies that touch: [Kim 2012](https://doi.org/10.1145/2366145.2366157) merges objects less than 10 cm apart, and in [Oude Elberink 2014](https://doi.org/10.5194/isprsarchives-xl-3-239-2014) whatever touches becomes one segment.
A network made for piles of equal, touching parts still finds only 49 to 70% of them ([Xu 2022](https://doi.org/10.1016/j.neucom.2022.04.023)).
Knowing the size matters there: with a limit that was 20% too large, the share of right answers fell from 58 to 11% for one part.
For a row of dwellings, footprints can give both the cuts and the width (my inference).

### 6. Good data and good matches matter more than a clever method

With better matches, the same grouping method went from an F1 of 82 to 93% ([Yu 2024](https://doi.org/10.1109/cvpr52733.2024.01854)).
[Tang 2022](https://doi.org/10.1109/cvpr52688.2022.00655) names its point features as the bottleneck, not its grouping: F1 fell from 97% with made-up matches to 27% on indoor scans.
[Hays 2006](https://doi.org/10.1007/11744047_40) blames most failures on weak descriptions as well.
When most matches are wrong, it pays to throw out the bad ones first: [Yuan 2022](https://doi.org/10.1007/978-3-031-20077-9_35) beats [Tang 2022](https://doi.org/10.1109/cvpr52688.2022.00655) with poor matches and loses to it with better ones ([Yu 2024](https://doi.org/10.1109/cvpr52733.2024.01854); [Han 2025](https://doi.org/10.48550/arXiv.2501.02041)).
Merging many views first improved one method greatly, and with complete data it was almost perfect ([Yang 2021](https://doi.org/10.1109/iros51168.2021.9635871)).
So align and merge all flight strips before looking for repeats (my inference).

### 7. More copies make finding easier too

If house A matches B, and B matches C, then A and C belong together even when they were not matched directly.
Following such links brought [Kerber 2012](https://doi.org/10.1111/j.1467-8659.2012.03226.x) close to 100% recall on one building, and let [Lipman 2010](https://doi.org/10.1145/1833349.1778840) connect two barely scanned cars in an airborne scan to the rest of their row.
Regular spacing does the same: [Mesolongitis 2012](https://doi.org/10.1109/cvprw.2012.6238910) found 63% instead of 39% of the partly hidden windows by using it.
Start with the most certain copies and extend from there, because early mistakes pass into everything that follows ([Rozenberszki 2024](https://doi.org/10.1109/cvpr52733.2024.01886); [Cho 2009](https://doi.org/10.1109/iccv.2009.5459322)).

### 8. Every method needs a tolerance

How much of the surface must match, and how closely, depends on the application ([Mitra 2013](https://doi.org/10.1111/cgf.12010)).
Five papers let the data decide:

- [Li 2010](https://doi.org/10.1016/j.cad.2009.10.001) accepts only tolerances at which every part has exactly one partner: too small and the copies differ, too large and neighbours get mixed up.
- [Li 2008](https://doi.org/10.1016/j.cad.2007.06.007) finds that intended symmetries hold at much smaller tolerances than accidental ones.
- [Ruhnke 2010](https://doi.org/10.1109/iros.2010.5649730) adds a type only while the gain in accuracy outweighs the larger model.
- [Demir 2015a](https://doi.org/10.1145/2766923) prefers the fewest types with the most instances.
- [Meidow 2026](https://doi.org/10.5194/isprs-annals-xi-2-2026-313-2026) works out how uncertain each roof plane is and tests whether two slopes could be equal, so that only a significance level has to be chosen.

### 9. The rules for merging are much the same

- Start from the copy that is closest to all others ([Demir 2015b](https://doi.org/10.1109/iccv.2015.248)) or has median density; the densest copy often has something unusual in it ([Friedman 2012](https://doi.org/10.1007/s11263-012-0575-y)).
  [Peethambaran & Wang 2017](https://doi.org/10.1111/cgf.13097) choose the storey that resembles its neighbours most and was scanned most completely, but then copy it instead of merging (pp. 6-7).
- Let ICP only shift, not turn, when the roof already gives the direction ([Wichmann & Kada 2016](https://doi.org/10.5194/isprs-annals-iii-3-371-2016)).
- Work on planes and edges: simply stacking the points of all copies gave only a small gain ([Zheng 2010](https://doi.org/10.1145/1833349.1778831)).
- Keep only what several copies show: points seen in at least 30% of the copies ([Bokeloh 2009](https://doi.org/10.1111/j.1467-8659.2009.01410.x)), planes seen in at least two copies and at least a quarter of them ([Zheng 2010](https://doi.org/10.1145/1833349.1778831)).
- Add a copied point only where the copy's own data supports it ([Cohen 2012](https://doi.org/10.1109/cvpr.2012.6247841)).
- Test first whether the copies agree; [Aijazi 2014](https://doi.org/10.5194/isprsannals-ii-3-1-2014) uses an analysis of variance.
- Stop adding copies when the merged model gets no sharper ([Bepler 2019](https://doi.org/10.1038/s41592-019-0575-8), for molecules).

The gain comes mainly from having more points, not from averaging out noise ([Bokeloh 2009](https://doi.org/10.1111/j.1467-8659.2009.01410.x)).
Only what occurs often gets better: [Hamdi-Cherif 2017](https://doi.org/10.1111/cgf.13216) recovers frequent details and loses rare ones.

### 10. Equal things are made equal at the end

Sizes, slopes and spacings that are nearly equal are set to exactly equal.
This can be the average over similar houses ([Zhu 2013](https://doi.org/10.1117/12.2031520)), one threshold per property ([Zhou 2016](https://doi.org/10.5194/isprs-archives-xli-b5-749-2016), on two TU Delft facades), a statistical test ([Meidow 2026](https://doi.org/10.5194/isprs-annals-xi-2-2026-313-2026)), or a joint fit of all elements ([Li 2011a](https://doi.org/10.1145/1964921.1964947); [Ceylan 2017](https://doi.org/10.1111/cgf.12788); [Previtali 2019](https://doi.org/10.5194/isprs-archives-xlii-2-w9-631-2019)).
This step can also erase a real small difference, so check the leftover error per dwelling (my inference).

## Where the papers disagree

- **Segment first, or together with matching?**
  Splitting first kept accidental matches low in [Li 2010](https://doi.org/10.1016/j.cad.2009.10.001).
  [Demir 2015a](https://doi.org/10.1145/2766923), [Triebel 2010](https://doi.org/10.15607/rss.2010.vi.009) and [Nan 2012](https://doi.org/10.1145/2366145.2366156) argue for solving both together, and [Karpathy 2013](https://doi.org/10.1109/icra.2013.6630857) lost about a quarter of the objects in the segmentation step.
- **A hand-made description, or a trained network?**
  It depends on the training data.
  In a comparison of 15 methods, voting with point pairs placed 75% of the objects and the best trained method 55% ([Hodaň 2018](https://doi.org/10.1007/978-3-030-01249-6_2)).
  A network trained on simulated piles of the same part scored 90%, where plain voting scored 26% ([Dong 2019](https://doi.org/10.1109/iros40897.2019.8967895)).
  Networks may not transfer: one trained indoors scored 4% on street scans ([Huang 2024](https://doi.org/10.1007/978-3-031-72754-2_16)).
  So a network only makes sense if you can simulate airborne scans of many dwelling types (my inference).
- **All points, or only striking ones?**
  Evenly spread points found more objects in [You 2022](https://doi.org/10.48550/arXiv.2211.13392) (90 against 42% for plain objects) and did better in [Bronstein 2011](https://doi.org/10.1145/1899404.1899405).
  Striking points gave the right orientation more often in [Corsia 2020](https://doi.org/10.5194/isprs-archives-xliii-b2-2020-391-2020) (7 against 39% the wrong way round).
  Perhaps use all points to find the places, and the rare details to turn them the right way (my reading).
- **One copy at a time, or all at once?**
  [Toldo 2008](https://doi.org/10.1007/978-3-540-88682-2_41) and [Isack 2011](https://doi.org/10.1007/s11263-011-0474-7) show how taking the best copy first can go wrong.
  In [Nan 2015](https://doi.org/10.1111/cgf.12554), choosing all windows and doors of a facade together scored 93% overlap with the hand-marked answer, against 85% for taking the best match first.
  With fixed settings, improved one-by-one methods still came out best ([Barath 2019](https://doi.org/10.1109/iccv.2019.00388); [Kluger 2020](https://doi.org/10.1109/cvpr42600.2020.00469)).
- **Are more copies always better?**
  In [Zheng 2010](https://doi.org/10.1145/1833349.1778831) the worse of two scans came out better because it had more repeats, and three copies were "probably too few".
  In [Cheng 2023](https://doi.org/10.52202/075280-0752) quality rose up to about 30 copies and then fell, because the alignment errors grew.
- **How much is repetition worth as evidence?**
  Most papers here rest on it.
  In the rooms of [Karpathy 2013](https://doi.org/10.1109/icra.2013.6630857), where many objects occur once, leaving it out lowered average precision only from 0.92 to 0.90.

## What this means for the thesis

### Your research questions

**Can it even be done?**
For roofs probably yes, given [Zhu 2013](https://doi.org/10.1117/12.2031520) and [Wichmann & Kada 2016](https://doi.org/10.5194/isprs-annals-iii-3-371-2016).
In real airborne data the second method even found two chimneys that the reference model lacks, because the same roof has six more like them ([Wichmann 2018](https://doi.org/10.14279/depositonce-6803), pp. 181-182).
It missed chimneys where a building has only one or too few of them, which its author calls a major limitation (p. 210).
Merging over a whole row of dwellings would remove exactly that limitation (my inference).
For walls there is little to go on besides [Tuttas 2011](https://doi.org/10.5194/isprsarchives-xxxviii-3-w22-131-2011).

**Which building types?**
Rows with equal widths, at least three or four identical units and some relief on the roof.
A regular spacing needs at least three copies in [Tevs 2014](https://doi.org/10.1145/2601097.2601220) and four windows in [Tuttas 2011](https://doi.org/10.5194/isprsarchives-xxxviii-3-w22-131-2011).
Dormers, chimneys and height steps matter because plain planes do not count as evidence.
Do not count on regular windows: in Berlin only 16% of the facades in mixed neighbourhoods have a grid of at least 3 by 3 equal elements, against 32% in the centre ([Schack 2015](https://doi.org/10.5194/isprsannals-ii-3-w4-197-2015)).
Flats repeat on the facade rather than on the roof, so a roof-first approach would have to compare whole blocks (my inference).
Footprints may be enough to find the rows: [Hecht 2015](https://doi.org/10.1080/23729333.2015.1055644) sorted buildings into types with 90 to 95% accuracy (only the abstract read).

**What if something changed?**
The papers offer several ways to keep a difference instead of discarding it:

- as an optional part or a part that may change length ([Kim 2012](https://doi.org/10.1145/2366145.2366157));
- as a dimension of its own next to the shared ones ([Ceylan 2017](https://doi.org/10.1111/cgf.12788));
- as a variation learned from several examples ([Sunkel 2013](https://doi.org/10.1111/cgf.12040));
- as a change in the arrangement only, when the shapes are too different to compare ([Tevs 2014](https://doi.org/10.1145/2601097.2601220));
- as what is left over after aligning a house with its type, which [Oude Elberink 2014](https://doi.org/10.5194/isprsarchives-xl-3-239-2014) suggests for finding attachments on street furniture;
- as a change between two scans: [Xu 2015](https://doi.org/10.3390/rs71215867) labels every place as changed, unchanged or unknown and finds new dormers that way, and comparing a dwelling with its type is the same task (last part my inference).

Expect this to be hard: in [Yeshwanth 2026](https://doi.org/10.48550/arXiv.2603.24713) "similar but not identical" was by far the most difficult class to recognise (score 0.18, against 0.65 for identical).
To tell "removed" from "not seen", use the direction of the laser pulses: [Thrun 2005](https://doi.org/10.1109/iccv.2005.221) and [Shi 2020](https://doi.org/10.1145/3414685.3417775) reject a copy that would put a surface where the sensor saw empty space.

**Does CityJSON support this?**
Partly, according to the [CityJSON 2.0.1 specification](https://www.cityjson.org/specs/2.0.1/):

- A geometry template stores a shape once and places it many times (section 3.4), and it may carry semantic surfaces.
- `Building` and `BuildingPart` may not use one: they are limited to solids and surfaces (section 2.3).
- `BuildingInstallation`, `BuildingConstructiveElement` and `BuildingFurniture` may use any geometry type (section 2.3), so a repeated dormer or balcony can be a template, but a repeated house must be written out each time.
- A `CityObjectGroup` with attributes could record which houses belong to the same project (section 2.5; my inference).
- The text allows rotation, translation and scaling and does not mention mirroring, which mirrored houses would need.

Sharing a shape also has a price: when one copy changes, all change ([Vonthron 2018](https://doi.org/10.1186/s40327-018-0061-x)), so an extended dwelling needs its own geometry (last part my inference).

**How to describe a type with parameters?**

- As a template fitted to all copies at once, which shows the dimensions they share ([Ceylan 2017](https://doi.org/10.1111/cgf.12788)).
- As simple shapes connected by joints, where a part may slide or be optional ([Kim 2012](https://doi.org/10.1145/2366145.2366157)).
- As a graph of roof planes with angles and optional nodes ([Schnabel 2008](http://hdl.handle.net/11025/10920)).
- The row itself as a start, a step and a count ([Chiang 2016](https://doi.org/10.1007/978-3-319-33111-9_33)), or as a rule for inserting a unit ([Bokeloh 2010](https://doi.org/10.1145/1833349.1778841)).
- For the step from window to dwelling: neighbouring parts that repeat in the same way are joined first and then repeated as a whole ([Wang 2011](https://doi.org/10.1111/j.1467-8659.2011.01885.x), rule M2).

### Your pipeline

| Step | What the papers offer | Watch out for |
|---|---|---|
| 1. Patterns on roofs | With footprints, compare dwelling with dwelling by a short description ([Oude Elberink 2014](https://doi.org/10.5194/isprsarchives-xl-3-239-2014)) and check with ICP. Without them, take the direction from the ridge and then look for the spacing ([Srinivasan 2015](https://doi.org/10.5244/c.29.136); [Pauly 2008](https://doi.org/10.1145/1399504.1360642)). | The unit found may be two dwellings instead of one ([Abbeloos 2017](https://doi.org/10.1109/3dv.2017.00056), Fig. 6a). |
| 2. Same building project | Compare roofs as graphs of simple shapes ([Zhu 2013](https://doi.org/10.1117/12.2031520)), group them by following matches ([Kerber 2012](https://doi.org/10.1111/j.1467-8659.2012.03226.x)), first within a row and then between rows ([Shin 2016](https://doi.org/10.1007/978-3-319-29363-9_4)). | Parts that resemble another part were the ones missed most in [Hodan 2017](https://doi.org/10.1109/wacv.2017.103). |
| 3. Align and merge | Align on planes and edges ([Zheng 2010](https://doi.org/10.1145/1833349.1778831); [Bokeloh 2009](https://doi.org/10.1111/j.1467-8659.2009.01410.x)) with shifts only ([Wichmann & Kada 2016](https://doi.org/10.5194/isprs-annals-iii-3-371-2016)); test whether the copies agree ([Aijazi 2014](https://doi.org/10.5194/isprsannals-ii-3-1-2014)). | ICP on all points locked onto parked cars in [Friedman 2012](https://doi.org/10.1007/s11263-012-0575-y). Work in local coordinates ([Shi 2016](https://doi.org/10.1111/cgf.12978); my inference for national grids). |
| 4. Walls | Windows are holes in the wall, or points from behind the glass ([Tuttas 2011](https://doi.org/10.5194/isprsarchives-xxxviii-3-w22-131-2011); [Aijazi 2014](https://doi.org/10.5194/isprsannals-ii-3-1-2014)). Another storey can fill a hole ([Min 2022](https://doi.org/10.3390/rs14081900)). Templates can be placed on a coarse model ([Nan 2015](https://doi.org/10.1111/cgf.12554); [Peethambaran & Wang 2017](https://doi.org/10.1111/cgf.13097)). The pattern of a well-scanned facade can fill in a badly scanned one ([Becker & Haala 2009](https://www.isprs.org/proceedings/XXXVIII/3-W4/pub/CMRT09_Becker_Haala.pdf)). | Copies help most when each was seen from another side ([Violante 2025](https://doi.org/10.1145/3721238.3730727)); houses in one row are all seen from the same side (my inference). |
| 5. BuildingParts | Optional and sliding parts ([Kim 2012](https://doi.org/10.1145/2366145.2366157)); shared and differing dimensions ([Ceylan 2017](https://doi.org/10.1111/cgf.12788)); grouping rules ([Wang 2011](https://doi.org/10.1111/j.1467-8659.2011.01885.x)). | Parts of a different size drop out of a pattern altogether ([Li 2010](https://doi.org/10.1016/j.cad.2009.10.001)). |
| 6. CityJSON | Templates for installations, groups for projects (see above). | No templates for buildings. |

Mirrored houses need attention in every step.
[Kerber 2012](https://doi.org/10.1111/j.1467-8659.2012.03226.x) and [Previtali 2013](https://doi.org/10.5194/isprsannals-II-5-W2-241-2013) leave mirrored copies out; [Shi 2016](https://doi.org/10.1111/cgf.12978) finds them by adding a mirrored copy of the input.

### The simplest version that could work

This is my suggestion, put together from the papers.
It needs footprints per dwelling, but no training data and no search for patterns.

1. Cut the scan into dwellings with the footprints.
2. Align the dwellings in pairs: take the direction from the footprint and let ICP only shift ([Wichmann & Kada 2016](https://doi.org/10.5194/isprs-annals-iii-3-371-2016)); also try each dwelling mirrored and turned by 180 degrees.
3. Put dwellings in one group if the leftover distance is small in both directions ([Figueiredo 2023](https://doi.org/10.1016/j.cag.2023.08.018)) and the copies agree ([Aijazi 2014](https://doi.org/10.5194/isprsannals-ii-3-1-2014)).
4. Merge each group on planes and edges ([Zheng 2010](https://doi.org/10.1145/1833349.1778831)).
5. Compare every dwelling with its merged model and label each place as equal, different or unknown ([Xu 2015](https://doi.org/10.3390/rs71215867)); the different places are the possible extensions.
6. Make sizes that are nearly equal exactly equal ([Li 2011a](https://doi.org/10.1145/1964921.1964947); [Ceylan 2017](https://doi.org/10.1111/cgf.12788)).

It can also serve as the baseline for any cleverer method.
If the footprints do not separate the dwellings, [Khoshelham 2007](https://www.isprs.org/proceedings/XXXVI/3-W52/final_papers/Khoshelham_2007.pdf) gives the simplest way to search for one example roof along a row (my assessment).

### A test that would answer "can it even be done?"

This is my suggestion too.
Take a row of identical houses in a very dense scan, thin it to the density you expect to work with, merge 2, 4, 8 and more copies, and measure the error against the dense original.
That gives a curve of accuracy against number of copies, which I found in none of the building papers: [Zheng 2010](https://doi.org/10.1145/1833349.1778831), [Demir 2015b](https://doi.org/10.1109/iccv.2015.248) and [Wichmann & Kada 2016](https://doi.org/10.5194/isprs-annals-iii-3-371-2016) judge the merged results by eye, and I saw no figures from [Zhu 2013](https://doi.org/10.1117/12.2031520) either.
Put the best single copy in the same plot: [Peethambaran & Wang 2017](https://doi.org/10.1111/cgf.13097) simply use that one, so merging has to beat it to be worth the effort (my suggestion).
In electron microscopy this plot is standard, and so is a check that needs no dense original: merge two halves of the copies separately and compare them (see [`other-fields.md`](other-fields.md)).

Choose the settings on one area and test on another.
The same method put 5% of the points in the wrong group with settings tuned per data set ([Magri 2014](https://doi.org/10.1109/cvpr.2014.505)), and 55% with one fixed setting on a larger set ([Barath 2019](https://doi.org/10.1109/iccv.2019.00388)).

## Point density

What the papers worked with, for comparison with your own data.

| Paper | Data | Density | Enough for |
|---|---|---|---|
| [Huang 2012](https://doi.org/10.1109/cvprw.2012.6238913) | airborne | about 0.3 points/m² (my arithmetic) | matching two scans, with about half of the matches right |
| [Wichmann & Kada 2016](https://doi.org/10.5194/isprs-annals-iii-3-371-2016) | airborne | 1.5 to 6 points/m² | dormers, if one building has several alike |
| [Zhu 2013](https://doi.org/10.1117/12.2031520) | roofs; the parts I saw do not name the scanner | about 5 points/m² | finding and merging similar roofs, according to the authors |
| [Tuttas 2011](https://doi.org/10.5194/isprsarchives-xxxviii-3-w22-131-2011) | airborne, oblique | about 5 points/m² on facades | window rows with at least four windows |
| [Meidow 2026](https://doi.org/10.5194/isprs-annals-xi-2-2026-313-2026) | airborne | about 20 points/m² per strip | whole roofs; dormers stay difficult |
| [Loiseau 2024](https://doi.org/10.1109/cvpr52733.2024.02633) | airborne | at least 20 points/m² | repeated shapes such as houses, trees and boats, stretched to fit |
| [Xu 2015](https://doi.org/10.3390/rs71215867) | airborne | 30 to 40 points/m² | changes between two flights of at least 10 cm and 4 m² |
| [Friedman 2011](https://doi.org/10.1109/3dimpvt.2011.35) | terrestrial | about 10 points/m² at 50 m | the vertical spacing of windows, not the windows themselves |
| [Shen 2011](https://doi.org/10.1145/2024156.2024218) | terrestrial | about 1,000 points/m² | splitting a facade into units |
| [Li 2015](https://doi.org/10.1109/3dv.2015.55) | mobile | resampled to 7.5 cm | windows, balconies and cars |
| [Becker & Haala 2009](https://www.isprs.org/proceedings/XXXVIII/3-W4/pub/CMRT09_Becker_Haala.pdf) | mobile | about 4 cm spacing | windows as holes in the facade |
| [Zhou 2016](https://doi.org/10.5194/isprs-archives-xli-b5-749-2016) | terrestrial | about 5 cm spacing | window outlines |
| [Bokeloh 2009](https://doi.org/10.1111/j.1467-8659.2009.01410.x) | terrestrial | about 1,000 points per copy | edges as evidence |
| [Zheng 2010](https://doi.org/10.1145/1833349.1778831) | mobile | at least 50 points per plane | merging; finding the copies needs far more |
| [Drost 2010](https://doi.org/10.1109/CVPR.2010.5540108) | range scans | spacing of 2.5 to 5% of the object size | finding a known object; 25 to 50 cm for a house 10 m wide (my arithmetic) |

## What nobody seems to have done

As far as the papers I read and my searches show:

- Measure how much the geometry of a building gains from each extra copy.
- Merge whole dwellings in a terrace, where all copies touch.
  [Zhu 2013](https://doi.org/10.1117/12.2031520) comes closest, with similar houses in an American residential area.
- Keep the difference between copies as information about a building.
  [Kim 2012](https://doi.org/10.1145/2366145.2366157) does so for furniture, with types that were learned beforehand; [Ceylan 2017](https://doi.org/10.1111/cgf.12788) does so for the dimensions of windows.
- Use repeats between buildings to recover walls from the air.
  From the street it has been done in part.
  [Nan 2015](https://doi.org/10.1111/cgf.12554) reuses hand-made templates on other buildings, working from photos.
  [Becker & Haala 2009](https://www.isprs.org/proceedings/XXXVIII/3-W4/pub/CMRT09_Becker_Haala.pdf) do so with patterns learned from the scan itself, but what they fill in is a guess that they do not check.
  Neither merges the data of the copies.

Treat this list with care.
I only found [Zhu 2013](https://doi.org/10.1117/12.2031520) at the very end, and OpenAlex lists no paper that cites it, so other work like it may be hidden too.

## Reading status

| Topic in `docs/literature.md` | Papers | Read in full | Not read |
|---|---:|---:|---:|
| Symmetry and regularity detection | 29 | 24 | 5 |
| Near-identical and deformed copies | 12 | 9 | 3 |
| Self-similarity in point sets | 7 | 6 | 1 |
| Buildings and urban scans | 26 | 19 | 7 |
| Discovering repeated objects in scans | 15 | 11 | 4 |
| Model-based detection and pose voting | 27 | 19 | 8 |
| Multi-instance registration and model fitting | 15 | 12 | 3 |
| Bin picking and industrial scenes | 22 | 15 | 7 |
| Instancing in CAD, BIM and meshes | 8 | 5 | 3 |
| Exemplar, few-shot and unsupervised learning | 20 | 19 | 1 |
| Reconstruction that exploits repeats | 4 | 4 | 0 |
| Repeated patterns in images | 17 | 13 | 4 |
| Other fields | 10 | 7 | 3 |
| **Total** | 212 | 163 | 49 |

**Other versions read.**
For some papers only another version was free: the 2012 report behind [Mitra 2013](https://doi.org/10.1111/cgf.12010), the 2012 technical report behind [Kerber 2012](https://doi.org/10.1111/j.1467-8659.2012.03226.x), and for six others a preprint, thesis, report or later version.
For [Lamdan 1988](https://doi.org/10.1109/ccv.1988.589995) I read a 1997 overview of the same method instead.
The notes say so for each paper.

**Not read.**
The notes list the 49 papers per topic.
These look worth getting through the TU Delft library:

- [Zhu 2013](https://doi.org/10.1117/12.2031520), before anything else;
- [Lu 2024](https://doi.org/10.1111/cgf.15238), [Dehbi 2016](https://doi.org/10.1111/tgis.12177) and [Zhou & Neumann 2012](https://doi.org/10.1109/cvpr.2012.6247692) on similar or regular buildings;
- [Wang 2016](https://doi.org/10.1111/cgf.13024) and [Jiang 2011](https://doi.org/10.1109/iccv.2011.6126285) on finding repeats in facades;
- [Xue 2019](https://doi.org/10.1016/j.isprsjprs.2018.12.005) on symmetries of buildings in point clouds;
- [Mattausch 2014](https://doi.org/10.1111/cgf.12286) on finding repeated objects in very large scans.

These are free to read in a browser, but the publishers block scripts:

- [Fan 2017](https://doi.org/10.1080/17538947.2016.1252433), [Hao 2019](https://doi.org/10.1109/access.2019.2947537), [Chen 2019](https://doi.org/10.1680/icsic.64669.225) and [Hecht 2015](https://doi.org/10.1080/23729333.2015.1055644);
- less relevant: [Wen 2013](https://doi.org/10.1155/2013/607086), [Sharif 2017](https://doi.org/10.1111/mice.12306), [Saydam 2021](https://doi.org/10.1109/access.2021.3120207), [Li 2012](https://doi.org/10.14358/pers.78.1.75) and [Frangakis 2002](https://doi.org/10.1073/pnas.172520299).

**How I looked for other papers.**
Web search, SciSpace, and OpenAlex for the papers that cite [Zheng 2010](https://doi.org/10.1145/1833349.1778831), [Zhou & Neumann 2012](https://doi.org/10.1109/cvpr.2012.6247692), [Wichmann & Kada 2016](https://doi.org/10.5194/isprs-annals-iii-3-371-2016) and a few others.

**Corrections to `docs/literature.md`.**
I compared its figures for the 14 papers that it treats as read, and that I could get, with the papers themselves: they agree.
"Tuttas 2013" was published in 2011.
The mark "(not read in full)" is out of date for 149 papers; I left the file as it is.
