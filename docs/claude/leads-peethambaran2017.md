# Leads from Peethambaran & Wang 2017

*Written by Claude, 2026-12-26.*
*The paper: Peethambaran & Wang 2017, [Enhancing Urban Façades via LiDAR-Based Sculpting](https://doi.org/10.1111/cgf.13097), read in full.*
*Page numbers are pages of the PDF.*
*How anything applies to dwellings or airborne data is my inference.*

## How close is it?

Close on one step (your step 4, walls), further away on the rest.

It takes a coarse box model and a street-level laser scan, cuts each wall into floors and tiles, and puts a hand-made template (window, door, balcony) in every tile.
The templates are then cut out of the box or added to it.

| | Peethambaran & Wang | Your plan |
|---|---|---|
| Scan | mobile, from the street | airborne |
| Buildings | city-centre blocks | terraces, mass housing |
| What repeats | floors and windows of one building | dwellings and buildings |
| Bad copies | replaced by the best one | merged with the others |
| Template | drawn by a person | comes from the merged points |
| Result | a mesh | CityJSON |

It says why it doesn't use airborne data: that covers walls only partly, so windows and balconies are lost (p. 1).

## Ideas to follow up

**1. "Best copy wins" as the baseline to beat (pp. 6-7).**
Every floor gets a score: how much it looks like its neighbours, plus how much of it was scanned.
Floors less than 70% of the size of the best floor count as badly scanned and are overwritten with the best one.
If merging your copies does not beat simply taking the best copy, merging is not worth it.

**2. The same score could weight the merge.**
A dwelling that was scanned well and resembles the others would count for more.

**3. It shows how differences get lost.**
A floor that really is different, but small, would be overwritten too.
For you, that would be a changed or extended dwelling.

**4. Windows are holes in the scan (p. 5).**
That needs points much closer together than the windows are wide; the authors look for gaps at a scale of 0.05-0.15 m (p. 15).
Check the spacing on the Estonian walls before planning on this.

**What to be careful with.**
The paper never counts how many windows it got right, and does not measure 3D accuracy.
Its one accuracy test uses a single model, and there a window of 1.4 × 1.5 m fits almost as well as the right one of 1.9 × 2.5 m (read off Fig. 22).
A person also has to fine-tune the alignment of scan and model (p. 3).

## Who cites it

Eleven papers, the same eleven in OpenAlex and Semantic Scholar.
As far as their abstracts and citing sentences show, none of them takes up the templates or the copying of floors.

- **[Xia & Wang 2019](https://doi.org/10.1109/jstars.2019.2897987), separating façades: the one to get.**
  By the same second author.
  It cuts a row of connected façades into buildings, using wall heights, edges and the positions of windows.
  Precision 85.5%, recall 74.6%, on street-level scans.
  In a terrace all walls are equally high, so that clue would drop out.
  *Abstract only; get it through the library.*
- **[Hao 2019](https://doi.org/10.1109/access.2019.2947537)** tests against it, and reports that it splits rows wrongly where windows are hard to see or a door spans two rows.
  Already in `literature-notes.md`.
- **[Wang 2018](https://doi.org/10.1109/jstars.2017.2781132)** is the review by the same two authors and a third, which is already in your reading notes.
- The other eight are on flood risk, landmarks, façade outlines, image-based LOD3 and the like.

## One step further along the trail

| Paper | Found through | Why | Read by me |
|---|---|---|---|
| [Becker & Haala 2009](https://www.isprs.org/proceedings/XXXVIII/3-W4/pub/CMRT09_Becker_Haala.pdf), *grammar supported façades* | earlier work by the same authors in the reference list | Learns the pattern of a façade where the scan is dense, and fills in the rest, also on neighbouring buildings in the same style (pp. 5-6). Your Estonian data are dense on one façade only. The filled-in parts are guesses, and nothing is measured. | in full |
| [Xia 2021](https://doi.org/10.1109/tgrs.2021.3087159), *building instances from ALS with maps* | same authors as Xia & Wang 2019 | Uses footprints to split airborne points into buildings: about 90% right, even with footprints 6 m off. | abstract |
| [Zhang 2021](https://doi.org/10.3390/rs13061136), *building instances from ALS* | search on the same topic | Even some detached houses are joined, because they stand close and are equally high (p. 15). In a terrace that is every house. | pp. 10-12, 15, 19 |
| [Wysocki 2024](https://arxiv.org/abs/2402.06288), *MLS2LoD3* | cites an LOD3 paper that cites this one | The same idea with a proper city model as the result: openings are cut out of the wall, and identifiers are kept (p. 7). | in full |
| [Deblock 2025](https://doi.org/10.5194/isprs-archives-xlviii-1-w6-2025-59-2025), *CityJSON LOD3.3* | the same LOD3 paper | Adds windows and doors, found in street photos, to models from Ravi's Geoflow. They are flat rectangles in the wall (p. 4), and the files pass the CityJSON validator (p. 7). Partly answers your question whether CityJSON supports this. | in full |
| [Zhang 2024](https://doi.org/10.1145/3687905), *Co-LOD* | cites Lin 2013, as this paper does | Compares parts across a whole neighbourhood to decide what is detail and what is main shape. Does not merge copies. | pp. 1-8, 12-14 |

I went through the papers citing Xia & Wang 2019, Hao 2019, Lin 2013, Shen 2011 and Pantoja-Rosero 2022, mostly by title.

## If you read it yourself

Pages 6-7 (section 4.2.2) and the limitations on p. 16 are enough.
After that I would read Becker & Haala 2009, which is free and six pages long.

- What does "size" mean in the 70% rule, and what would it mean for a dwelling?
- When is the best single copy good enough, and when do you need to merge?
- Which of the clues for splitting a row are left when all houses are the same?
