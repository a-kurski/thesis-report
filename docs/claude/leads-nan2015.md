# Leads from Nan et al. 2015

*Written by Claude, 2026-12-23.*
*The paper: Nan, Jiang, Ghanem & Wonka 2015, [Template Assembly for Detailed Urban Reconstruction](https://doi.org/10.1111/cgf.12554), read in full with its two supplements.*
*A summary is at the end of [`literature-notes.md`](literature-notes.md); the PDFs are in `local/papers/` (`Nan2015_...`).*
*Page numbers are pages of the PDF.*
*How anything applies to dwellings or airborne data is my inference: the paper works on facades in street-level photos.*

## Why it matters

It adds LOD3-like detail to coarse building models by placing ready-made 3D windows, doors and arches on the walls.
It rests on the same assumption as this thesis: buildings by the same developer share their elements (p. 3).
It also shows this working across buildings: templates made for one building are reused on others in the same style (Fig. 11).

It does not take over your idea.
The templates are drawn by hand from one example, and the copies are never merged to get a better shape.
The authors name "extract templates from laser scans" as future work (p. 9).

## Ideas to follow up

**1. Let the merged copies be the template.**
Here a person draws the template; in your pipeline, step 3 (align and merge) could produce it.
The thesis would then be: coarse model, plus a template from merged ALS points, placed on every copy.

**2. Choose all copies in a row at once.**
The method first collects too many possible matches, then picks the best set in one optimisation (pp. 6-7).
A good set matches well, is evenly spaced, covers the facade, uses few groups, and never overlaps.
For a terrace: the dwellings may not overlap and must fill the row.
That addresses the weak spot in section 5 of the review, copies that touch.
On 24 facades this scored 93% overlap with the hand-marked answer, against 85% for taking the best match first (p. 8).
The paper never mentions mirrored copies; a mirrored dwelling would need its own template.

**3. Only the choosing step carries over, not the matching.**
Matches are found by comparing photos, because the authors found their point clouds too sparse and noisy (p. 5).
With ALS you need another way to score a match, such as the distance left after ICP.

**4. Templates that cut into the wall.**
Some templates stick out of the wall, others make a hole in it (supplement 1, p. 2).
A CityJSON geometry template can only add a shape, so it suits a dormer or balcony but not a recessed window.

**5. A measure for step 4 (walls).**
Overlap divided by union, against facades marked by hand, is easy to copy.
It says nothing about 3D accuracy, which the paper does not measure.

## Papers to follow up

In order of use to you.

| Paper | Link to Nan 2015 | Why | Read by me |
|---|---|---|---|
| [Nan 2010](https://doi.org/10.1145/1833349.1778830), *SmartBoxes* | cited by it | The same idea on mobile laser scans, with a user pointing. Trusts the points where they are good and the regular spacing where they are poor (pp. 5-6); a copy may still differ in size (p. 8). | in full |
| [Peethambaran & Wang 2017](https://doi.org/10.1111/cgf.13097), *LiDAR-based sculpting* | cites it | Fits templates of the smallest repeating facade part to laser scans, then cuts them into a coarse model. Looks like the closest successor. | abstract; get it through the library |
| [Lin 2013](https://doi.org/10.1145/2461912.2461969), *residential scenes from LiDAR* | cited by it | A counter-argument: says low-rise housing lacks the repetition of high-rise buildings. You need an answer to that. | abstract |
| [Froech 2024](https://doi.org/10.1007/978-3-031-43699-4_21), *facade details from MLS* | found while searching | Matches laser points to a library of window models. Only 57% right on a real facade (p. 12), and sensitive to sparse points (p. 16), so expect worse from the air. | in full |
| [Kelly 2017](https://doi.org/10.1145/3130800.3130823), *BigSUR* | cites it | A similar optimisation for whole city blocks, using footprints, meshes and street photos. | abstract |
| [Zhang 2022](https://doi.org/10.1109/cw55638.2022.00018), *3D windows for LoD2 CityGML* | cites it | Adds windows to an existing semantic model, from its textures. | abstract |
| [Jiang 2016](https://doi.org/10.1109/tvcg.2015.2480059), *layout regularization* | same group | Finds which elements should be aligned, equal in size or evenly spaced, and enforces it. | abstract |
| [Zhou & Neumann 2013](https://doi.org/10.1016/j.gmod.2012.09.001), *residential areas from aerial LiDAR* | cited by it | Right data and right building type. | title only |

I would start with Nan 2010 and Peethambaran & Wang 2017.
I went through all 34 references and 38 citing papers that OpenAlex lists, mostly by title; the rest looked less relevant.

## For your theory chapter

The chapter on `main` says that the algorithm of `@Li2016a` (fitting boxes) "appears to have been the foundation for PolyFit".
PolyFit itself says it generalises another paper by the same group (its p. 2): Li, Wonka & Nan 2016, [Manhattan-World Urban Reconstruction from Point Clouds](https://doi.org/10.1007/978-3-319-46493-0_4).
It does not cite `@Li2016a`.
Nan 2015 already chose from candidates with the same kind of optimisation (0-1 linear programming), but PolyFit does not credit it for that.

## If you read it yourself

About five pages: the assumptions on p. 3, section 5 on pp. 5-7, and the limitations on pp. 8-9.
Questions to keep in mind:

- What would replace the photo in each step if you only had ALS points?
- Which of the four terms in equation 11 still makes sense for a row of dwellings?
- What would the method do with a house that has an extension?

Liangliang Nan's page is on the 3D geoinformation group's website, and Ravi co-authored City3D with them, so your supervisors may be able to put you in touch.
