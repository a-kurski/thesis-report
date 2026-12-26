# Notes on the papers

*Written by Claude. 2026-12-15, last sections added 2026-12-16, 2026-12-23 and 2026-12-26. Based on 183 papers read in full: 163 of the 212 in [`docs/literature.md`](../literature.md) and 20 others. The remaining 49 have no free PDF that I could download.*
*Summary and advice are in [`literature-review.md`](literature-review.md); the PDFs are in `local/papers/`.*
*The notes are based on the full text of each paper, unless an entry says "Not read in full".*
*Anything marked as my inference, my arithmetic or my assessment is not in the paper.*
*Relevance is my judgement of how useful a paper is for this thesis, not of its quality.*

## Symmetry and regularity detection

### Mitra 2006

*Partial and approximate symmetry detection for 3D geometry* ([link](https://doi.org/10.1145/1141911.1141924)).
PDF: `Mitra2006_Partial-and-approximate-symmetry-detection-for-3D-geometry.pdf`.
Relevance: **medium**.

- **Input:** meshes and a laser scan, reduced to 1,000-2,500 surface samples; output is a symmetry graph of matched patches.
- **Mechanism:** pair samples with similar principal curvatures, turn each pair into a transformation (7D), find peaks with mean shift, verify each peak by region growing with ICP.
- Chambord castle reduced to 14% of its size using eight modes; about 5 minutes on 2006 hardware.
- Points with equal principal curvatures are thrown away because they do not fix a rotation; planar points are in that group, so on a roof only creases would vote (my inference).
- **Limits:** all votes share one space, so small copies drown in noise; continuous symmetries are missed.
- Does not fuse the copies, only factors them out.

### Pauly 2008

*Discovering structural regularity in 3D geometry* ([link](https://doi.org/10.1145/1399504.1360642)).
PDF: `Pauly2008_Discovering-structural-regularity-in-3D-geometry.pdf`.
Relevance: **high**.

- **Input:** meshes or point clouds, one user parameter (sample spacing h = smallest scale of interest); no template.
- Assumes the copies lie on a one- or two-parameter lattice (translation, rotation, scaling).
- **Mechanism:** group patches by curvature, refine each pairwise transformation with ICP, map transformations to 2D, fit a grid that scores missing cells and outliers explicitly, then register all copies at once.
- Outdoor laser scan of a building (about 250k points): two translational window grids found although they hold only about 35k of the points; about 3 minutes.
- Uses the result for repair: the representative element is copied into holes and sparse areas before meshing; fusing all copies for super-resolution is named as future work.
- **Limits:** copies off the lattice are ignored (the castle's chimneys), and slowly changing spacing (an ellipse) breaks the model; needs enough repetitions because the signal is the regularity itself.
- A terrace with equal dwelling widths is exactly the one-parameter translation case.

### Li 2015

*Approximate 3D partial symmetry detection using co-occurrence analysis* ([link](https://doi.org/10.1109/3dv.2015.55)).
PDF: `Li2015_Approximate-3D-Partial-Symmetry-Detection-Using-Co-occurrence-Analysis.pdf`.
Relevance: **medium**.

- **Input:** mobile-mapping city scan (IQmulus and TerraMobilita, 96 scenes, resampled at 7.5 cm) and scanned sculptures; fully unsupervised, any arrangement.
- **Mechanism:** curvature-histogram descriptors at high-curvature points, a dictionary of features, then EM over which features keep occurring in the same relative position, then spectral clustering into building blocks.
- F-score 0.74 on the city scans (windows, cars, balconies), against 0.55 for rigid ICP with a hand-picked template, 0.48 for symmetry-factored embedding and 0.58 without the EM step.
- Lesson: weak single features become usable when evidence is pooled over all copies and over the whole area of each copy.
- **Limits:** fails where the data has little curvature or very uneven density; pairwise matching does not scale to a large scene.
- Does not fuse copies.

### Berner 2008

*A graph-based approach to symmetry detection* ([link](https://doi.org/10.2312/VG/VG-PBG08/001-008)).
PDF: `Berner2008_A-Graph-Based-Approach-to-Symmetry-Detection.pdf`.
Relevance: **low**.

- **Input:** terrestrial scans and synthetic data; unsupervised.
- **Mechanism:** points where the surface "locks in" (slippage features) become nodes of a nearest-neighbour graph; RANSAC grows matching subgraphs; ICP region growing checks the points.
- Dresden Zwinger scan: two of three large copies found, the third lost to noise and holes.
- **Limits:** too few stable point features on real scans, which the same group fixed a year later with feature lines (Bokeloh 2009).

### Bokeloh 2009

*Symmetry detection using feature lines* ([link](https://doi.org/10.1111/j.1467-8659.2009.01410.x)).
PDF: `Bokeloh2009_Symmetry-Detection-Using-Feature-Lines.pdf`.
Relevance: **high**.

- **Input:** terrestrial scans up to 7.7 million points; unsupervised, any rigid arrangement, no lattice needed.
- **Mechanism:** crease lines instead of points; two non-parallel lines fix a coordinate frame; matches are checked by an iterative-closest-line alignment, then by region growing on the points, allowing some copies to disagree (20%, 30% with holes).
- Hannover old town hall: 19 classes found, about 50 minutes; no false positives in the museum scan.
- Fuses copies: pools the points of all copies, drops points supported by fewer than 30% of them, smooths, and writes the result back; the gain came mainly from the higher sampling density, not from averaging noise (p. 9).
- Density needs: at least 40 neighbours in the line-detection window and about 1,000 points per symmetric part, which at 10 points/m2 means features about 2 m across and a whole roof per copy (my arithmetic).
- **Limits:** copies must be exactly alike; parts may not nest or overlap.

### Bokeloh 2010

*A connection between partial symmetry and inverse procedural modeling* ([link](https://doi.org/10.1145/1833349.1778841)).
PDF: `Bokeloh2010_A-connection-between-partial-symmetry-and-inverse-procedural-modeling.pdf`.
Relevance: **medium**.

- **Input:** clean meshes and two facade scans (one of them 1.2 million points).
- **Mechanism:** cut the model along curves that run through a matching (symmetric) area; the piece beyond the curve ("docker") can then be swapped, inserted or deleted, and the cuts are organised into a shape grammar with rules for one- and two-way grids.
- Shifts the question from "what repeats" to "where can the thing be cut so that the pieces fit": for a terrace, the party-wall line is such a cut (my inference).
- A pattern shows up as an insert/delete pair, so even two copies define a rule for lengthening a row.
- No user input; one parameter (similarity radius, 1.6% of the object size); 3.5 minutes for the facade.
- **Limits:** needs nearly exact copies, rigid only; the grammar is not canonical.
- Relevance: theory for the parametric model question (how to describe a row as rules), more than for detection at ALS density.

### Lipman 2010

*Symmetry factored embedding and distance* ([link](https://doi.org/10.1145/1833349.1778840)).
PDF: `Lipman2010_Symmetry-factored-embedding-and-distance.pdf`.
Relevance: **medium**.

- **Input:** point sets thinned to 1,000 to 2,000 points, including an aerial laser scan of a row of cars, a street scan and a scanned bridge.
- **Mechanism:** instead of listing transformations, record for every pair of points how well the shape maps onto itself when one is moved to the other, then use the eigenvectors of that matrix (short random walks between matches) to group points that are copies of each other.
- In the aerial scan two very sparsely sampled cars were still linked to the rest of the row (Figs 8c and 10); the authors note that local properties alone would probably not identify them as cars.
- "Finding orbits is generally more robust than finding transformations since orbit clustering exploits consistency relations between found transformations to recover missed transformations" (p. 8).
- Partial matches are allowed by asking for only a share of the points to align (usually 0.2 to 0.4).
- **Limits:** cost grows with more than the square of the number of points, so small scenes only; three parameters set by hand; small details are ignored.
- Same principle as following links in Kerber 2012: more copies make detection easier (my inference).

### Sunkel 2011

*Learning line features in 3D geometry* ([link](https://doi.org/10.1111/j.1467-8659.2011.01858.x)).
PDF: `Sunkel2011_Learning-Line-Features-in-3D-Geometry.pdf`.
Relevance: **medium**.

- **Input:** terrestrial scans (Hannover, a church).
- **Mechanism:** the user draws one to four example strokes along an element; a chain model of local relief patches plus segment lengths and angles finds all similar strokes within seconds.
- In the Hannover old town hall: 24% missed (32 of 133) with no false positives across several classes; "all windows" from 4 strokes missed 7 of 84.
- A model trained on one house found windows in other houses of the same street (Fig. 8).
- Forerunner of Sunkel 2013; shows how little supervision is needed.
- **Limits:** a hole in the data along the stroke breaks the match; fixed up-direction.

### Kerber 2012

*Scalable symmetry detection for urban scenes* ([link](https://doi.org/10.1111/j.1467-8659.2012.03226.x)).
PDF: `Kerber2012_Symmetry-Detection-in-Large-Scale-City-Scans_tech-report.pdf`.
Relevance: **high**.
Version: read in the 2012 technical report version, *Symmetry detection in large scale city scans*.

- **Input:** the whole Hannover terrestrial city scan, 463 million points, 14 GB, and copies of it up to 490 GB.
- **Mechanism:** crease lines, reduced about 170 times in size, rendered as 128 x 128 line images at sparse feature points, turned into orientation histograms of 8 numbers; nearest neighbours in that space are candidates, confirmed by a fast image alignment, then joined into groups by following the links.
- Compares places by what they look like, not by the transformation between them, so it scales nearly linearly: Hannover took 66 to 70 minutes on one machine.
- Following links (a matches b, b matches c) raises recall to nearly 100% at few false positives on one annotated building.
- The only paper in the set that finds the same element across different buildings of a city, which is the first half of the thesis's "same building project" step.
- A fixed up-direction removes most of the ambiguity; the authors exclude mirror images, which terraces often need.
- **Limits:** depends on crease lines, so it fails where sampling drops; street scans only.

### Shi 2016

*Symmetry and orbit detection via Lie-algebra voting* ([link](https://doi.org/10.1111/cgf.12978)).
PDF: `Shi2016_Symmetry-and-Orbit-Detection-via-LieAlgebra-Voting.pdf`.
Relevance: **medium**.

- **Input:** meshes, mostly clean.
- **Mechanism:** improves the voting of Mitra 2006 by measuring distances between transformations in a way that does not depend on where the object sits in the coordinate system; regular patterns become straight lines or planes in the voting space for rotations and shifts alike.
- Shows that the original voting space gives different answers after the model is moved or turned.
- Practical point for ALS in national coordinates: shift to a local origin before voting on transformations (my inference; the effect comes from rotations far from the origin).
- Finds mirrored copies by adding a mirrored copy of the whole model to the input, a trick that would also work for mirrored terrace houses (second half my inference).
- **Limits:** small parts get few votes, noise smears the clusters, about 45,000 sampled pairs for a small model.

### Podolak 2006

*A planar-reflective symmetry transform for 3D shapes* ([link](https://doi.org/10.1145/1179352.1141923)).
PDF: `Podolak2006_A-planar-reflective-symmetry-transform-for-3D-shapes.pdf`.
Relevance: **medium**.

- **Input:** meshes, voxels (64 cubed) and simulated range scans.
- **Mechanism:** gives every possible mirror plane a score between 0 and 1 for how well the shape mirrors onto itself, computed by weighted votes from random point pairs; peaks are refined by an ICP-like step that moves the plane.
- About 8 s per model for 1% noise (2 million point pairs).
- From one-sided simulated scans of 907 models the centre of symmetry was closer to that of the whole model than the centre of mass in 90% of cases.
- Useful for the ridge plane of a gable roof or the party-wall plane of a mirrored pair (my inference).
- **Limits:** mirror symmetry only; small local symmetries drown in the score of the whole.

### Martinet 2006

*Accurate detection of symmetries in 3D shapes* ([link](https://doi.org/10.1145/1138450.1138462)).
PDF: `Martinet2006_Accurate-detection-of-symmetries-in-3D-shapes.pdf`.
Relevance: **medium**.

- **Input:** polygon models, including scanned objects treated as a whole and large CAD scenes.
- **Mechanism:** finds an object's symmetries from the extrema of moment functions; then describes each separate part by a short vector that does not depend on position, rotation, mirroring or meshing, groups equal parts, and builds the symmetries of the whole from the parts.
- Parts with equal vectors were truly identical in 92 to 100% of cases at order 6 and in all cases at order 8 (Table II).
- Storing each repeated part once reduced file size by 2.7 to 8.3 times, including a power plant of 12.7 million triangles and 525,000 parts.
- An early case of "find equal parts, store one and place it n times", the same idea as geometry templates in CityJSON (my inference).
- **Limits:** parts must be complete and separable (connected polygons); tested up to 1% noise; not for partial scans.

### Kazhdan 2004

*Symmetry descriptors and 3D shape matching* ([link](https://doi.org/10.1145/1057432.1057448)).
PDF: `Kazhdan2004_Symmetry-descriptors-and-3D-shape-matching.pdf`.
Relevance: **low**.

- **Input:** whole objects as voxels or spherical functions.
- **Mechanism:** measures how mirror-symmetric or k-fold rotation-symmetric an object is about every axis through its centre of mass, with spherical harmonics; used to improve shape search in a set of 1,890 household models.
- Under a second per object.
- **Limits:** whole, isolated objects only; no partial or repeated parts. Low relevance.

### Wang 2011

*Symmetry hierarchy of man-made objects* ([link](https://doi.org/10.1111/j.1467-8659.2011.01885.x)).
PDF: `Wang2011_Symmetry-Hierarchy-of-ManMade-Objects.pdf`.
Relevance: **medium**.

- **Input:** clean meshes already split into parts.
- **Mechanism:** a graph of parts with "is a copy of" and "touches" links is merged step by step by fixed rules: group copies before assembling neighbours, larger groups first, mirror before rotation and translation; the result is a tree.
- Rule M2 is the relevant one: neighbouring parts that repeat in the same way are joined first and then repeated as a whole, which turns "windows, doors and dormers repeat" into "the dwelling repeats" (second half my inference).
- Under 2 s for most models, 15 s for one with 71 parts, after a few minutes of symmetry detection.
- Close to the split into Building and BuildingPart (my inference).
- **Limits:** exact copies only, depends on the first segmentation, rules are a choice and not proven best.

### Tevs 2014

*Relating shapes via geometric symmetries and regularities* ([link](https://doi.org/10.1145/2601097.2601220)).
PDF: `Tevs2014_Relating-shapes-via-geometric-symmetries-and-regularities.pdf`.
Relevance: **medium**.

- **Input:** clean meshes by artists.
- **Mechanism:** each shape becomes a graph whose nodes are its symmetries (mirror, rotation, lattice) and whose edges say how these relate; two shapes are matched by matching graphs, so parts correspond even when the geometry differs.
- Adding the symmetry structure to plain geometry raised correct matches from 0.38 to 0.46 (bicycles) and 0.58 to 0.68 (windmills); for beds geometry alone was best.
- Lattices need at least three copies in a row, mirror and half-turn symmetries two.
- Transferable idea: compare buildings by their arrangement (number of units, spacing, mirrored pairs) when their geometry is too poor or changed (my inference).
- **Limits:** not for scans, coarse matches only.

### Li 2008

*Detecting approximate symmetries of discrete point subsets* ([link](https://doi.org/10.1016/j.cad.2007.06.007)).
PDF: `Li2008_Detecting-approximate-symmetries-of-discrete-point-subsets.pdf`.
Relevance: **low**.

- **Input:** up to a few hundred characteristic points (corners) of a CAD model.
- **Mechanism:** start from three points that form an isosceles triangle and add one point at a time while a tolerance still exists that keeps all distance groups apart; this gives rings of points with rotation symmetry.
- About 100 points within a minute in 2D; 345 s for 438 points in 3D, after splitting by height.
- Intended symmetries appear at clearly smaller tolerances than accidental ones (at least 10 times in the 2D example).
- **Limits:** rotation and rotation-with-mirroring only, no rows; corners must already be known. Superseded for this purpose by Li 2010.

### Li 2010

*Detecting design intent in approximate CAD models using symmetry* ([link](https://doi.org/10.1016/j.cad.2009.10.001)).
PDF: `Li2010_Detecting-design-intent-in-approximate-CAD-models-using-symmetry.pdf`.
Relevance: **medium**.

- **Input:** solid CAD models with slightly wrong faces (up to 438 vertices), as made by reverse engineering; not points.
- **Mechanism:** split the model into simple closed parts first, group equal parts, then look for regular arrangements of the part centres and check that the parts themselves agree, allowing missing positions.
- Splitting first is what keeps the number of accidental regularities low: 7 to 13 spurious on two models and 5 on the largest, while every regularity a person had marked was found.
- Tolerance comes from the data: a regularity is valid only for the range of tolerances in which every point still has exactly one partner; too small and copies differ, too large and neighbours get mixed up.
- That range is a principled way to set the "how alike is alike" threshold, for instance for row houses with slightly different ridge heights (my inference).
- **Limits:** needs a clean solid model; parts that differ (other radius, rounded edge) fall out of the arrangement even when a person sees one pattern, which is exactly the modified-dwelling case (second half my inference).

### Combes 2008

*Automatic symmetry plane estimation of bilateral objects in point clouds* ([link](https://doi.org/10.1109/cvpr.2008.4587605)).
PDF: `Combes2008_Automatic-symmetry-plane-estimation-of-bilateral-objects-in-point-clouds.pdf`.
Relevance: **low**.

- **Input:** point clouds of single objects, mostly faces of about 80,000 points.
- **Mechanism:** estimates the mirror plane directly with a closed-form step inside an ICP-like loop, then a version with many weighted matches per point, from coarse to fine.
- Going through a general rigid transformation, as earlier methods did, gave 40 to 70% larger residuals when 7% of the points were missing.
- Over 150 tests with up to 20% of points without a counterpart the largest error was 0.15 degrees and 0.12 mm; 160 s on average.
- A refinement tool once a mirrored pair has been found (my inference); no repetition, and the object must be isolated.

### Hruda 2023

*Local reflectional symmetry detection in point clouds using a simple PCA-based shape descriptor* ([link](https://doi.org/10.5220/0011622200003417)).
PDF: `Hruda2023_Local-Reflectional-Symmetry-Detection-in-Point-Clouds-Using-a-Simple-PCA-Based-Shape-Descriptor.pdf`.
Relevance: **medium**.

- **Input:** raw indoor scans as point clouds, 234,000 to 1.9 million points, 12 scenes.
- **Mechanism:** describe about 10,000 sample points by the three eigenvalues of their neighbourhood, leave out flat areas, let similar pairs vote for a mirror plane, take the density peaks, then cut out and refine the symmetric part.
- 8 to 24 s per scene, 134 s for the largest; stable under moderate noise; results shown visually only.
- Needs no mesh and no curvature, so it is one of the simplest starting points for point clouds.
- Fails with long straight edges, which produce many meaningless planes, and with objects that are small compared with the scene; ridges, eaves and single dwellings in a tile are exactly that (my inference).
- **Limits:** mirror symmetry only.

### Gao 2021

*PRS-Net: planar reflective symmetry detection net for 3D models* ([link](https://doi.org/10.1109/tvcg.2020.3003823)).
PDF: `Gao2021_PRS-Net-Planar-Reflective-Symmetry-Detection-Net-for-3D-Models.pdf`.
Relevance: **low**.

- **Input:** single objects voxelised to 32 cubed, trained on ShapeNet.
- **Mechanism:** a 3D network predicts three mirror planes and three axes; it trains without labels because the loss is the distance between the shape and its mirrored self; duplicates and poor planes are removed afterwards.
- 1.8 ms per object; lowest error of nine methods on its own test set (0.11 against 0.17 for the next best, times 0.01).
- **Limits:** whole, isolated objects and at most three planes; no repetition by translation.
- Low relevance; the idea of training on the symmetry itself instead of labels is worth knowing.

### Shi 2020

*SymmetryNet* ([link](https://doi.org/10.1145/3414685.3417775)).
PDF: `Shi2020_SymmetryNet-learning-to-predict-reflectional-and-rotational-symmetries-of-3D-shapes-from-single.pdf`.
Relevance: **low**.

- **Input:** one depth image of an object that has already been cut out.
- **Mechanism:** a network predicts for each point its mirrored or rotated partner as well as the plane or axis, then a check rejects symmetries that would place surface in space the sensor saw to be empty.
- Predicting the partners helped accuracy more than any other component.
- The geometric method it compares with (Ecins 2018) was precise but missed most symmetries when much of the object was hidden.
- Useful idea: test a proposed copy against empty space, as in Thrun 2005.
- **Limits:** supervised, single objects, no repeats by translation.

### Kobsik 2023

*Partial symmetry detection for 3D geometry using contrastive learning with geodesic point cloud patches* ([link](https://doi.org/10.48550/arXiv.2312.08230)).
PDF: `Kobsik2023_Partial-Symmetry-Detection-for-3D-Geometry-using-Contrastive-Learning-with-Geodesic-Point-Cloud.pdf`.
Relevance: **medium**.
Version: read in the arXiv version of July 2026, where the method is called SymCL.

- Version read: arXiv v2 of July 2026 (SymCL).
- **Input:** meshes of single objects (PartNet, 24 categories), cut into patches along the surface.
- **Mechanism:** a network learns a 32-number description of each patch that does not change under rotation, mirroring, shift or scale, trained without labels; all patches are then clustered at once (HDBSCAN), each cluster is checked with ICP, and accepted regions are grown.
- Finds a group of k copies as one cluster instead of many pairs; comparing 5,000 patches took 54 s against about 48 hours for pairwise ICP.
- Coverage of the true repeats 0.82 with given parts and 0.85 without, but overlap with the true parts only 0.32 without given parts.
- Patches on plain surfaces all look alike (a tap's pipe matched nearly everything), so the ICP check is needed; flat roofs would do the same (my inference).
- The authors reimplemented Mitra 2006 because no public code exists, and found it very sensitive to its parameters.
- **Limits:** needs a surface for distances along it, trained on furniture; "the benchmark is far from saturated".

### Je 2024

*Robust symmetry detection via Riemannian Langevin dynamics* ([link](https://doi.org/10.1145/3680528.3687682)).
PDF: `Je2024_Robust-Symmetry-Detection-via-Riemannian-Langevin-Dynamics.pdf`.
Relevance: **medium**.

- **Input:** points sampled from single shapes (20 3D models, 2D letters).
- **Mechanism:** same voting space as Mitra 2006, but the peaks are found by noisy hill climbing over a smoothed density (Langevin dynamics) instead of mean shift.
- F1 for mirror planes 0.75, 0.68 and 0.44 at 0, 1 and 3% noise, against 0.59, 0.50 and 0.35 for Mitra 2006 and 0.13 to 0.32 for two learned methods.
- 30 s to 15 minutes per shape; code is public.
- Translations are only shown as a proof of concept: the displacement between every two points is the vote.
- Lesson: the weak point of voting is finding the peaks under noise, not the voting itself (my inference).
- **Limits:** mirror planes of isolated shapes; no scenes.

### Mitra 2013

*Symmetry in 3D geometry: extraction and applications* ([link](https://doi.org/10.1111/cgf.12010)).
PDF: `Mitra2013_Symmetry-in-3D-Geometry-Extraction-and-Applications.pdf`.
Relevance: **high**.
Version: read in the Eurographics 2012 report version.

- Survey of symmetry detection in 3D geometry; the version read is the Eurographics 2012 state-of-the-art report that the journal article is based on.
- Splits methods by global/partial, exact/approximate, extrinsic/intrinsic, and shows that nearly all partial-symmetry detectors share three stages: feature selection, aggregation of local evidence (hash table, transformation space, feature graph or correspondence matrix), and extraction followed by verification and refinement, usually with ICP and region growing.
- Defines an approximate partial symmetry by two numbers, the share of the surface covered and the alignment error; loosening one improves the other, so every detector needs a tolerance chosen for the application.
- Brute-force cost for partial rigid symmetry is about O(n^3.5) point comparisons, which is why every method prunes first.
- States the thesis's central idea directly: symmetric parts are repeated measurements of the same underlying geometry, so they can be averaged to denoise, used to fill holes, or acquired once at high resolution and only located elsewhere; it adds that reliable detection is the hard part in severely undersampled data (p. 17).
- Planes and straight edges have infinitely many partial symmetries (slippage), so a flat roof plane alone cannot fix a transformation; the evidence has to come from corners, ridges, chimneys and dormers.
- Open problems named in 2012: noisy or incomplete scans, city-scale data, and categories such as "windows" whose members are not related by any fixed transformation.

Not read, because I could not download a free PDF: [Zheng 2014](https://doi.org/10.1111/cgf.12309), [Ecins 2016](https://doi.org/10.1109/icra.2016.7487376), [Nagar 2020](https://doi.org/10.1016/j.patcog.2020.107483), [Hruda 2021](https://doi.org/10.1007/s00371-020-02034-w), [Liu 2010](https://doi.org/10.1561/0600000008).

## Near-identical and deformed copies

### Mitra 2010

*Intrinsic regularity detection in 3D geometry* ([link](https://doi.org/10.1007/978-3-642-15558-1_29)).
PDF: `Mitra2010_Intrinsic-Regularity-Detection-in-3D-Geometry.pdf`.
Relevance: **medium**.

- Finds grids of repeated details on bent surfaces, such as a tyre track or a curved façade.
- **Input:** a scan of the surface as a mesh of about 50,000 points.
- **Mechanism:** flattens the surface, turns the relief into a small image, compares the image with shifted copies of itself to find the steps of the grid, and then corrects and checks every position.
- Found most of the grid with up to 35% of the surface missing, and also with strong noise; Pauly 2008 found only a small flat piece of the same grid.
- Names what a grid cannot tell by itself: where a unit starts, how large it is, and which step is the basic one; for a terrace the party walls or footprints have to decide this (last part my inference).
- For a curved terrace the same trick would be to straighten the row along the street first (my inference).
- **Limits:** only surfaces that can be flattened; tested on four small objects made of modelling clay.

### Ovsjanikov 2008

*Global intrinsic symmetries of shapes* ([link](https://doi.org/10.1111/j.1467-8659.2008.01273.x)).
PDF: `Ovsjanikov2008_Global-Intrinsic-Symmetries-of-Shapes.pdf`.
Relevance: **low**.

- Finds the symmetry of a shape that has bent, such as a person in a different pose.
- **Mechanism:** describes every point by the shape's basic vibration patterns, which stay the same when it bends; a bent symmetry then becomes an ordinary mirror symmetry in that description.
- Finds only symmetries of the whole shape, and cannot tell rotations apart: on a five-armed shape it found two of the ten symmetries (Raviv 2010).
- Dwellings do not bend, so this is not needed for roofs (my assessment).
- **Limits:** needs a closed mesh; parts of a shape are left for later work.

### Xu 2009

*Partial intrinsic reflectional symmetry of 3D shapes* ([link](https://doi.org/10.1145/1661412.1618484)).
PDF: `Xu2009_Partial-intrinsic-reflectional-symmetry-of-3D-shapes.pdf`.
Relevance: **low**.

- Finds mirror lines on parts of a bent shape, for instance one for each person in a group.
- **Mechanism:** pairs of points with similar surroundings vote for the line halfway between them, with distances measured along the surface; the best lines are then refined one region at a time.
- The whole can lack any symmetry while its parts have it, and dividing a shape by these parts gives more sensible pieces than cutting at folds.
- In a terrace of mirrored dwellings the mirror lines would lie on the party walls between them (my inference).
- **Limits:** closed meshes with few holes (up to 4% of the triangles were removed in the tests); about two hours for 3,000 sample points.

### Xu 2012

*Multi-scale partial intrinsic symmetry detection* ([link](https://doi.org/10.1145/2366145.2366200)).
PDF: `Xu2012_Multi-scale-partial-intrinsic-symmetry-detection.pdf`.
Relevance: **low**.

- Finds symmetric regions of different sizes that overlap in one shape: a group of dancers, one dancer, one arm.
- **Mechanism:** first sorts pairs of matching points by the distance between them, which separates the sizes, and then groups the points for every size on its own.
- Grouping everything at once mixes the sizes; on a street the windows, dwellings and blocks also repeat at different distances and could be handled one size at a time (last part my inference).
- **Limits:** distances are measured along the surface, so the result changes completely when two parts touch; needs a connected mesh, and incomplete data is left for later work.

### Raviv 2010

*Full and partial symmetries of non-rigid shapes* ([link](https://doi.org/10.1007/s11263-010-0320-3)).
PDF: `Raviv2010_Full-and-Partial-Symmetries-of-Non-rigid-Shapes.pdf`.
Relevance: **low**.

- Gives a general definition of approximate symmetry for shapes that bend, and a way to find it, also when only a part is symmetric.
- **Mechanism:** matches points that have similar distances to all other points, drops combinations that change the distances too much, and refines the rest.
- Symmetries that were missed are filled in by combining the ones found: if dwelling 1 fits 2 and 2 fits 3, then 1 must fit 3, which also helps to find wrong matches (last part my inference).
- For parts there is no single best answer: leaving out more of the shape always improves the fit, so someone has to choose how much may be left out.
- **Limits:** meshes of 1,000 to 2,000 points; minutes per shape.

### Gal 2006

*Salient geometric features for partial shape matching and similarity* ([link](https://doi.org/10.1145/1122501.1122507)).
PDF: `Gal2006_Salient-geometric-features-for-partial-shape-matching-and-similarity.pdf`.
Relevance: **low**.

- Finds parts of one model that look alike, at any size and orientation, such as the suction cups on an octopus arm.
- **Input:** a fine triangle mesh.
- **Mechanism:** covers the surface with curved patches, large where it is smooth and small where it has detail; clusters of strongly curved patches become the few striking features, and matching three patches at a time votes for the movement between two features.
- Smooth areas get few descriptions, so the search spends its effort on the detail; on roofs that would be dormers, chimneys and ridges rather than planes (last part my inference).
- A model with 544,000 points was described by 5,330 patches and 113 features.
- Needs fewer points than spin images to find all copies, and also finds copies of another size.
- **Limits:** needs a fine mesh, because curvature cannot be measured on a coarse one; using it on point clouds is left for later work.

### Bronstein 2011

*Shape Google* ([link](https://doi.org/10.1145/1899404.1899405)).
PDF: `Bronstein2011_Shape-google-Geometric-words-and-expressions-for-invariant-shape-retrieval.pdf`.
Relevance: **low**.

- Shape Google: finds the same object in a database of 3D models by describing it as a list of geometric words, as a search engine does with text.
- **Mechanism:** describes every point, sorts the descriptions into a few dozen standard types, and compares how often each type occurs; counting pairs of neighbouring types keeps some of the layout.
- Its best version scored 98% on average over bending, holes, noise and other changes, where 100% means that the right model always comes first.
- With large parts missing, the version without training nearly always failed (3 to 7%); training on examples of damaged models raised this to 79%.
- Describing every point worked better than describing only striking points (85% against 66 to 79%).
- Counts of roof part types could sort dwellings into groups quickly, but not place the copies (my inference).
- **Limits:** closed meshes of single objects; says nothing about where copies are in a scene.

### Sidi 2011

*Unsupervised co-segmentation of a set of shapes via descriptor-space spectral clustering* ([link](https://doi.org/10.1145/2024156.2024160)).
PDF: `Sidi2011_Unsupervised-co-segmentation-of-a-set-of-shapes-via-descriptor-space-spectral-clustering.pdf`.
Relevance: **low**.

- Divides a set of similar objects, such as 28 vases, into the same parts without any examples.
- **Mechanism:** cuts every object into pieces, describes each piece by numbers such as its size, thickness and distance from the base, and groups the pieces of all objects together.
- Two pieces that differ a lot are still linked when others in the set lie in between; with more objects the result gets better.
- The same could link a plain dwelling to a heavily extended one through slightly extended ones (my inference).
- Labelled 88% of the surface correctly on average, at most about 10 percentage points below a method trained on examples.
- An object unlike all others gets wrong labels, because nothing links it to the set.
- **Limits:** whole, separate meshes; the number of part types must be given.

### Chen 2024

*DAE-Net: deforming auto-encoder for fine-grained shape co-segmentation* ([link](https://doi.org/10.1145/3641519.3657528)).
PDF: `Chen2024_DAE-Net-Deforming-Auto-Encoder-for-fine-grained-shape-co-segmentation.pdf`.
Relevance: **low**.

- DAE-Net: learns a small set of part templates from a collection of objects, and builds every object from a selection of them.
- **Input:** 3D models of one kind, as blocks on a grid of 64 by 64 by 64.
- **Mechanism:** for every template a network says whether the object has this part, where it goes, how it is stretched, and how it is slightly deformed; it learns by rebuilding the shapes, without labels.
- Penalising the use of many parts gives compact sets, but then rare parts disappear, which for houses would be the changes by owners (last part my inference).
- The list of parts an object has is enough to sort objects into types, which is close to a parametric dwelling with options such as a dormer or an extension (last part my inference).
- Overlap with the correct parts was 76.9% on average, against 56.2% for the best earlier method.
- **Limits:** needs complete, solid models (55 to 5,263 per kind in the tests) and 2.5 to 8 hours of training per kind; surfaces such as the roof of a car are not found as parts.

Not read, because I could not download a free PDF: [Mukhopadhyay 2016](https://doi.org/10.1109/icpr.2016.7899900), [Wang 2019](https://doi.org/10.1111/cgf.13865), [Hu 2012](https://doi.org/10.1111/j.1467-8659.2012.03175.x).

## Self-similarity in point sets

### Ruhnke 2010

*Unsupervised learning of compact 3D models based on the detection of recurrent structures* ([link](https://doi.org/10.1109/iros.2010.5649730)).
PDF: `Ruhnke2010_Unsupervised-learning-of-compact-3D-models-based-on-the-detection-of-recurrent-structures.pdf`.
Relevance: **medium**.

- **Input:** indoor and outdoor terrestrial laser scans.
- **Mechanism:** builds an "alphabet" of small scan patches and rewrites the scan as copies of them; a new patch is kept only if it improves the Bayesian information criterion, which weighs accuracy against the number of patches.
- 70 patches of 10 cm radius covered 95% of a corridor scene (7% of the rebuilt points had no counterpart); outdoors 410 patches of 25 cm radius covered 87%.
- A principled way to let the data decide how many types there are (my inference for building types).
- Replacing sparse areas by the stored patch raised the point density there, a simple form of fusing copies.
- **Limits:** patches are pieces of surface, mostly flat, not building parts; the outdoor set took 12.5 hours.

### Guillemot 2012

*Non local point set surfaces* ([link](https://doi.org/10.1109/3dimpvt.2012.71)).
PDF: `Guillemot2012_Non-Local-Point-Set-Surfaces.pdf`.
Relevance: **low**.

- **Input:** noisy, unevenly sampled scans of objects.
- **Mechanism:** splits the surface into a smooth base and fine height differences, then replaces each height by a weighted mean over all places on the object whose surroundings look alike; where nothing is alike it falls back to ordinary local smoothing.
- Keeps features that local smoothing removes, also in sparse and noisy areas, as judged from the figures.
- Scales are set in multiples of the point spacing (base 10 to 20 times, fine scale 2 to 4 times), a useful habit for airborne data too (second half my inference).
- **Limits:** works at the scale of surface texture, not building parts; computing time grows with the square of the number of points; may leave halos along edges.

### Digne 2014

*Self-similarity for accurate compression of point sampled surfaces* ([link](https://doi.org/10.1111/cgf.12305)).
PDF: `Digne2014_Selfsimilarity-for-accurate-compression-of-point-sampled-surfaces.pdf`.
Relevance: **low**.

- **Input:** very dense scans of art objects, plus one terrestrial city scan of 70 million points.
- **Mechanism:** describes small patches as height maps and writes each as a mix of 16 to 32 learned basic patches, so that only the mix has to be stored.
- Less than one bit per point with an error below the scanner precision for 99% of the points in the main example.
- On the city scan the sparse areas were filtered out: the authors call it a case that breaks their assumptions.
- **Limits:** compression only; assumes dense, smooth surfaces.

### Hamdi-Cherif 2017

*Super-resolution of point set surfaces using local similarities* ([link](https://doi.org/10.1111/cgf.13216)).
PDF: `Hamdi-Cherif2017_SuperResolution-of-Point-Set-Surfaces-Using-Local-Similarities.pdf`.
Relevance: **medium**.

- **Input:** single or repeated scans of objects with repeated texture.
- **Mechanism:** compares small patches after removing their overall curvature, pools the points of all similar patches and resamples each patch at a higher resolution; needs no registration of the scans.
- At low noise the error was 0.007 against 0.012 for the next best method, but at the highest noise tested the advantage was gone (0.059 against 0.056).
- Frequent details came back sharply, rare ones were lost and some false detail appeared near sharp edges.
- The clearest statement of the idea behind densifying from copies: many sparse samplings of the same detail add up to one dense sampling.
- The same limits would apply to houses: what occurs once, such as an extension, is not improved, and edges are the risky places (my inference).

### Hu 2019

*Local frequency interpretation and non-local self-similarity on graph for point cloud inpainting* ([link](https://doi.org/10.1109/tip.2019.2906554)).
PDF: `Hu2019_Local-Frequency-Interpretation-and-Non-Local-Self-Similarity-on-Graph-for-Point-Cloud.pdf`.
Relevance: **low**.

- **Input:** scans of objects with holes.
- **Mechanism:** cuts the cloud into cubes, finds the cube elsewhere that looks most like the damaged one (mean normal and variation of normals, mirrored cubes included), aligns it and fills the hole with it, smoothed to fit.
- Much closer to the truth than four hole-filling methods that only use the surroundings of the hole (at least 11 dB on average).
- Uses one source, not several, so it copies that source's errors as well (second half my inference).
- **Limits:** voxelised, dense objects; nothing on buildings apart from one small house model.

### Zeng 2020

*3D point cloud denoising using graph Laplacian regularization of a low dimensional manifold model* ([link](https://doi.org/10.1109/tip.2019.2961429)).
PDF: `Zeng2020_3D-Point-Cloud-Denoising-Using-Graph-Laplacian-Regularization-of-a-Low-Dimensional-Manifold.pdf`.
Relevance: **low**.

- **Input:** object point clouds with added noise.
- **Mechanism:** links each small patch to its 16 nearest patches, weighted by how alike they are, and smooths them together.
- Lowest error on average among seven methods at all three noise levels tested.
- In practice only neighbouring patches are compared, so it uses likeness nearby and not repeats further away.
- Low relevance: removes noise, whereas airborne data mainly lacks points (my assessment).

Not read, because I could not download a free PDF: [Hubo 2008](https://doi.org/10.1016/j.cag.2008.01.012).

## Buildings and urban scans

### Friedman 2011

*Real time detection of repeated structures in point clouds of urban scenes* ([link](https://doi.org/10.1109/3dimpvt.2011.35)).
PDF: `Friedman2011_Real-Time-Detection-of-Repeated-Structures-in-Point-Clouds-of-Urban-Scenes.pdf`.
Relevance: **medium**.

- **Input:** terrestrial scans processed one vertical scanline at a time; about 10 points/m2 at 50 m range.
- **Mechanism:** turn each scanline into a 1D signal (angles between successive points), resample it to equal height steps, take the Fourier transform; the strongest non-zero frequency is the storey or window period.
- No template, no training; works where single windows are unreadable, because it only needs the period.
- Compression example: 70% of the points removed by keeping one period.
- **Limits:** vertical periodicity only; a small error in the period accumulates, for which they suggest ICP per copy.

### Friedman 2012

*Online detection of repeated structures in point clouds of urban scenes for compression and registration* ([link](https://doi.org/10.1007/s11263-012-0575-y)).
PDF: `Friedman2012_Online-Detection-of-Repeated-Structures-in-Point-Clouds-of-Urban-Scenes-for-Compression-and.pdf`.
Relevance: **high**.

- Journal version of the above, adding plane detection, summing the spectra of neighbouring columns, and scan registration.
- States that the method is "not appropriate for low-rise residential structures" because they have no vertical repeats, and that periodicity is hard to see at low resolution (sec. 4.6.2).
- Uses the copy of median density as representative, not the densest one, because the densest copy usually has something unusual in it.
- For the thesis: the idea transfers to terraces only if the signal runs along the row (ridge or eaves direction) instead of vertically (my inference).
- Running ICP on all points afterwards made their scan registration worse, because it locked onto parked cars (sec. 6.3).

### Zheng 2010

*Non-local scan consolidation for 3D urban scenes* ([link](https://doi.org/10.1145/1833349.1778831)).
PDF: `Zheng2010_Non-local-scan-consolidation-for-3D-urban-scenes.pdf`.
Relevance: **high**.

- Closest match to the thesis's "repeats fill in for sparse data" idea, on vehicle-mounted LiDAR of facades.
- **Input:** noisy scans with holes; the user marks one example of the repeated part, and voxel-descriptor voting finds the rest.
- Fusion: split each copy into planes by RANSAC, align copies with a confidence-weighted ICP, cluster matching planes over all copies, take a weighted median plane, project the points onto it, then do the same with boundary lines inside each plane.
- Simply overlaying the registered copies and running a general point-consolidation method gave only a marginal gain; working on planes and lines gave the gain (Fig. 2 and sec. 3).
- A plane must be seen in at least two copies, or a quarter of them, to survive, so rare extras are removed.
- With three copies and much noise it invented false detail (Fig. 11), and the authors call three "probably too few"; of two other scans the worse one came out better because it had more repeats (Figs 9 and 10).
- Evaluation is visual only: there was no reference data, and a test with three to five copies on made-up 2D data is also judged by eye (Fig. 8).
- **Limits:** needs a user query; automatic detection on such data is left as future work, which Shen 2011 then provides.
- Detection uses 0.1 m voxels with more than 50 points, far above airborne density; the fusion half needs only planes with at least 50 points.

### Shen 2011

*Adaptive partitioning of urban facades* ([link](https://doi.org/10.1145/2024156.2024218)).
PDF: `Shen2011_Adaptive-partitioning-of-urban-facades.pdf`.
Relevance: **high**.

- **Input:** terrestrial facade scans, about 1,000 points/m2; also images.
- **Mechanism:** look for cutting planes where horizontal edges are dense and vertical edges rare, cut the facade into slices, group similar slices by translation-only ICP and voxel overlap, then move all cuts so that slices in one group get the same size; repeat recursively.
- Looks for the boundaries between units instead of the units, so it still works with few repeats, or none.
- 48 of 60 eTRIMS images partitioned well; about 3 minutes for a scan of 300k points.
- Makes the Zheng 2010 fusion fully automatic.
- **Limits:** one flat (or developable) facade, axis-aligned grids; an error in the first split cannot be undone.
- Transferable idea: splitting a terrace into dwellings is the same 1D cutting problem, with the constraint that all units in a group have equal width.

### Li 2011b

*2D-3D fusion for layer decomposition of urban facades* ([link](https://doi.org/10.1109/iccv.2011.6126329)).
PDF: `Li2011b_2D-3D-fusion-for-layer-decomposition-of-urban-facades.pdf`.
Relevance: **medium**.

- **Input:** sparse LiDAR plus photographs of the same facade, registered by hand.
- **Mechanism:** give photo regions a depth from the LiDAR planes, find repeats separately in each depth layer of the photo, then collapse all LiDAR floors into one slab and extrude a clean model.
- Detecting repeats in the photo and using them on the points works because the photo is dense where the points are sparse.
- **Limits:** flat facades, manual registration; if the copies really differ, the output wrongly makes them identical (Fig. 6).

### Mesolongitis 2012

*Detection of windows in point clouds of urban scenes* ([link](https://doi.org/10.1109/cvprw.2012.6238910)).
PDF: `Mesolongitis2012_Detection-of-windows-in-point-clouds-of-urban-scenes.pdf`.
Relevance: **medium**.

- **Input:** 96 facades from terrestrial scans, 6,614 windows annotated; resolution varies inside one scan.
- **Mechanism:** turn the facade into a binary image of holes, let every detected window vote for local lattices, and place windows where lattices agree.
- Precision 0.89, recall 0.81; recall on partly hidden windows rose from 0.39 to 0.63 and on fully hidden ones from 0.01 to 0.24.
- Shows in numbers what regularity adds: it recovers hidden copies at almost no cost in precision.
- **Limits:** wrong columns appear when a large lattice fits badly; facades must be flat.

### Previtali 2013

*Automated detection of repeated structures in building facades* ([link](https://doi.org/10.5194/isprsannals-II-5-W2-241-2013)).
PDF: `Previtali2013_Automated-detection-of-repeated-structures-in-building-facades.pdf`.
Relevance: **medium**.

- **Input:** terrestrial scans of facades, 5 mm to 2 cm spacing.
- **Mechanism:** constrained RANSAC planes, a rule tree that labels them (window, door, wall), ICP plus a voxel correlation score for similarity, then a lattice fit in transformation space that lets row and column spacing vary, iterated with the grouping.
- Adapts Pauly 2008 to grids with uneven spacing, with one weight per node saying how well it is supported; holes in the data get weight near 0.
- 235 of 240 manually labelled nodes found, none wrong (Table 1).
- Similarity score of 0.7 used as cut-off; translation only, mirrored copies not handled.
- Works with few repeats, even in one direction only, which is the terrace case (my inference).

### Tuttas 2011

*Window detection in sparse point clouds using indoor points* ([link](https://doi.org/10.5194/isprsarchives-xxxviii-3-w22-131-2011)).
PDF: `Tuttas2013_WINDOW-DETECTION-IN-SPARSE-POINT-CLOUDS-USING-INDOOR-POINTS.pdf`.
Relevance: **high**.
Listed as Tuttas 2013 in `docs/literature.md`, but the proceedings and the DOI are from 2011.

- **Input:** oblique airborne laser scans from a helicopter, four passes at 45 degrees, about 5 points/m2 on the facades; the only airborne facade paper in this group.
- **Mechanism:** points that went through the glass ("indoor points") mark the windows; they are rastered, correlated with 2 m line masks, and the window spacing is read from a Fourier transform per direction, falling back to density peaks.
- Needs at least four windows in a direction before the frequency is trusted.
- Works on the long regular facades of one building (Alte Pinakothek); on small facade parts with a single window the results are poor, with many false alarms.
- Closest evidence that repetition can make facade detail recoverable at ALS density, and of its limit: repetition only helps when there is enough of it.
- **Limits:** one building evaluated, doors and recesses taken for windows, window size not derived.

### Aijazi 2014

*Automatic detection and feature estimation of windows for refining building facades in 3D urban point clouds* ([link](https://doi.org/10.5194/isprsannals-ii-3-1-2014)).
PDF: `Aijazi2014_Automatic-Detection-and-Feature-Estimation-of-Windows-for-Refining-Building-Facades-in-3D-Urban.pdf`.
Relevance: **high**.

- **Input:** mobile laser scans, several passes over the same street on different days.
- **Mechanism:** windows are holes in the projected facade; their size and outline are then estimated by averaging over alike windows in the facade and over the same window in other passes, with the weight of each source set by an analysis of variance.
- On the New York set precision 0.92 and recall 0.73 from a single pass, against 0.894 and 0.810 for Mesolongitis 2012 as reported by the authors; on the multi-pass set accuracy 0.917 and F1 0.912.
- Transferable idea: test whether the copies really agree before averaging over them, and let repeated surveys (AHN3, 4, 5, 6) add evidence next to the repeats (second half is my inference).
- **Limits:** needs holes of 0.5 to 5 m to be visible, so MLS density.

### Srinivasan 2015

*Structural symmetries from motion for scene reconstruction and understanding* ([link](https://doi.org/10.5244/c.29.136)).
PDF: `Srinivasan2015_Structural-Symmetries-from-Motion-for-Scene-Reconstruction-and-Understanding.pdf`.
Relevance: **medium**.

- **Input:** photographs, sparse structure-from-motion points.
- **Mechanism:** pairwise transformations between 3D keypoints in polar form; peaks in direction are clear, the period is ambiguous by an integer, so several candidate periods are kept and the one whose copies look alike in the images wins; the pattern then constrains bundle adjustment.
- Says outright that lattice fitting after Pauly 2008 fails on noisy, sparse points because clusters smear and the fit falls into local minima.
- Lesson: find the direction first, then the period; check each candidate period with a second cue. For a terrace the direction is given by the ridge or footprint (my inference).
- Two real and one simulated data set, shown visually.

### Díaz-Vilariño 2015

*Automatic detection and segmentation of columns in as-built buildings from point clouds* ([link](https://doi.org/10.3390/rs71115651)).
PDF: `Díaz-Vilariño2015_Automatic-Detection-and-Segmentation-of-Columns-in-As-Built-Buildings-from-Point-Clouds.pdf`.
Relevance: **low**.

- **Input:** terrestrial scans of two interiors, thinned to 5 cm.
- **Mechanism:** project to a top view of 8 cm pixels, then Hough transform for circles and generalised Hough for rectangles of unknown size.
- Recall 0.63 to 0.95 for round columns with no false positives; recall 0.7 to 0.9 and precision 0.53 to 0.69 for rectangular ones, depending on how many scans were used.
- Each column is found on its own; the repetition is not used.
- Relevance is low: shape is known beforehand. Shows that voting in a 2D raster copes with gaps.

### Demir 2015a

*Coupled segmentation and similarity detection for architectural models* ([link](https://doi.org/10.1145/2766923)).
PDF: `Demir2015a_Coupled-segmentation-and-similarity-detection-for-architectural-models.pdf`.
Relevance: **medium**.

- **Input:** clean triangle models of 50 buildings, not scans.
- **Mechanism:** choose the smallest set of component types that covers the model, weighted so that types with many instances are cheaper (minimum-weight exact set cover); components grow at the same time from several seeds.
- About 4 minutes on average, 21 at worst; results as fine as or finer than those of human modellers, who needed 22 to 132 minutes.
- Stable up to 2% vertex displacement (of the model diagonal), breaks at 3%.
- Argues that segmenting first and matching afterwards gives worse parts than solving both together.
- Transferable idea: "fewest types, most instances" is a criterion for choosing the repeated unit of a terrace (my inference).
- **Limits:** scans with noise and uneven density are future work.

### Demir 2015b

*Procedural editing of 3D building point clouds* ([link](https://doi.org/10.1109/iccv.2015.248)).
PDF: `Demir2015b_Procedural-Editing-of-3D-Building-Point-Clouds.pdf`.
Relevance: **high**.

- **Input:** building point clouds up to 1.8 million points; the user's strokes choose regions and a template.
- **Mechanism:** RANSAC planes and distance clusters, a sliding template to find copies (same orientation, any spacing), then a consensus model: ICP between all pairs of copies, the copy closest to all others becomes the base, the rest are merged if the ICP error is small, and the result is resampled with edge preservation.
- In the example building 93% of the components ended with 1.2 to 4 times their original number of points.
- With the cloud thinned to 20% and 1% noise added, at most 5% of the component labels were lost.
- Also turns the repeats into a tree and a split grammar for editing.
- **Limits:** user interaction, needs several copies, shown visually only; city-scale LiDAR is named as future work.

### Zhou 2016

*Exploring regularities for improving façade reconstruction from point clouds* ([link](https://doi.org/10.5194/isprs-archives-xli-b5-749-2016)).
PDF: `Zhou2016_Exploring-regularities-for-improving-facade-reconstruction-from-point-clouds.pdf`.
Relevance: **medium**.

- TU Delft paper (Zhou, Gorte, Zlatanova) on terrestrial scans of two TU Delft facades, about 5 cm spacing.
- **Mechanism:** windows are holes in the wall plane; ICP against the densest window groups windows of one type; then orientation, size, alignment and spacing are each clustered and every member is snapped to its cluster centre, for nine kinds of regularity within a window, among alike windows and among different windows.
- Simplest form of "make equal things equal": one distance threshold per property (0.05 rad, 0.1 m).
- **Limits:** holes in one flat wall only; results checked by overlay, no numbers.

### Previtali 2019

*Automated detection and layout regularization of similar features in indoor point cloud* ([link](https://doi.org/10.5194/isprs-archives-xlii-2-w9-631-2019)).
PDF: `Previtali2019_AUTOMATED-DETECTION-AND-LAYOUT-REGULARIZATION-OF-SIMILAR-FEATURES-IN-INDOOR-POINT-CLOUD.pdf`.
Relevance: **medium**.

- **Input:** a synthetic scan of a two-storey building (8 million points, about 1,000 points/m2).
- **Mechanism:** recursive splitting of each floor where wall lines are dense, voxel correlation to group like rooms (cut-off 0.7), then a least-squares regularisation with "same shape", "same alignment" and "same spacing" constraints; spacings that are multiples of a base unit are tied to it.
- Recovers the simulated layout, with noise up to 5 cm and with a missing area, to within 2 mm at the room centres.
- Interior counterpart of Shen 2011: split first, then compare.
- **Limits:** synthetic only, right-angled rooms, translation only.

### Schnabel 2008

*Shape recognition in 3D point-clouds* ([link](http://hdl.handle.net/11025/10920)).
PDF: `Schnabel2008_Shape-recognition-in-3D-point-clouds.pdf`.
Relevance: **high**.

- **Input:** any point cloud; examples include a stereo city model with L-shaped roofs and a roof with dormers.
- **Mechanism:** detect planes, cylinders, spheres, cones and tori by RANSAC, link neighbouring shapes in a graph, and search it for a small query graph with constraints (angles, sizes, parallelism); nodes can be optional (hipped ends), context only (the roof under a dormer) or repeating (stairs).
- Search takes under 10 ms once the graph is built (0.3 to 4 s).
- One of the few that works on roofs, and plane graphs are feasible at airborne density: a dwelling's roof could be the query, searched for along the row (my inference).
- **Limits:** the query is written by hand (learning it from an example is future work), no recall figures; the neighbour distance decides whether houses across an alley get joined (Fig. 1).

### Cohen 2012

*Discovering and exploiting 3D symmetries in structure from motion* ([link](https://doi.org/10.1109/cvpr.2012.6247841)).
PDF: `Cohen2012_Discovering-and-exploiting-3D-symmetries-in-structure-from-motion.pdf`.
Relevance: **medium**.

- **Input:** street photos (99 to 191 per set, four sets).
- **Mechanism:** image matches that contradict the recovered camera positions are evidence of repeats; RANSAC turns them into translations, rotations and mirror planes (mirrored descriptors find the mirrored copies), which are then added as terms in the bundle adjustment.
- Adds 2.5% to almost 20% extra points by copying, but only where at least one photo supports the copied point.
- Lesson: complete a copy only where its own data does not contradict it.
- **Limits:** the weights of the regularity terms are critical and were set per data set.

### Ceylan 2014

*Coupled structure-from-motion and 3D symmetry detection for urban facades* ([link](https://doi.org/10.1145/2517348)).
PDF: `Ceylan2014_Coupled-structure-from-motion-and-3D-symmetry-detection-for-urban-facades.pdf`.
Relevance: **medium**.

- **Input:** unordered photos of a facade; the user marks one repeated element in one photo.
- **Mechanism:** find the element in every rectified photo by template matching, fit a grid per photo, then place all photos on one global grid by solving for whole-number row and column shifts that agree around loops; the grid is kept as a constraint in the bundle adjustment.
- Correct on 8 of 9 buildings and on a low-resolution copy of one; standard structure-from-motion (Bundler) was correct on 3 of the 9 (Table I).
- Using the repeats as a constraint removed drift along long facades.
- The unrepeated details are what tells neighbouring copies apart: matching leans on features outside the grid or on small differences between cells.
- **Limits:** flat facades and even spacing; small irregular gaps defeat it (Fig. 15).
- Names elements repeated across different buildings ("building colonies") as future work, which is the thesis's case.

### Thrun 2005

*Shape from symmetry* ([link](https://doi.org/10.1109/iccv.2005.221)).
PDF: `Thrun2005_Shape-from-symmetry.pdf`.
Relevance: **medium**.

- **Input:** single-view depth images of household objects on a table.
- **Mechanism:** hypothesise one of eight symmetry types, reflect the points, and score: a reflected point may land on a seen point (support) or in hidden space (new information), but landing in space the sensor saw as empty counts against the symmetry.
- Finds part symmetries by growing regions; 30 s to 5 min per object.
- Transferable idea: use visibility as negative evidence. With ALS the same test needs the flight path or pulse direction (my inference).
- **Limits:** no repetition by translation (named as an extension), small objects only.

### Wang 2016

*Automatic modeling of urban facades from raw LiDAR point data* ([link](https://doi.org/10.1111/cgf.13024)).
**Not read in full**, because I could not download a free PDF: based on the abstract and on the summary that SciSpace gives.
Relevance: **medium** (as far as I can tell).

- Finds repeated elements on facades in laser scans, aligns them, and uses all copies to fill the gaps of each one.
- **Mechanism:** chooses the repeats in one optimisation that weighs fit, regularity and simplicity; merges the points of the aligned copies; fits exact models with equal positions; adds copies that the scan missed.
- After Zheng 2010 the closest paper on merging copies on facades (my assessment).

### Hao 2019

*Saliency-guided repetition detection from facade point clouds* ([link](https://doi.org/10.1109/access.2019.2947537)).
**Not read in full**, because I could not download a free PDF: based on the abstract and on the summary that SciSpace gives.
Relevance: **low** (as far as I can tell).

- Finds repeated elements on facades by using only the striking points.
- **Mechanism:** rates every point by how rare it is on the whole facade and how much it differs from its surroundings, cuts the striking points into vertical and then horizontal strips, and checks that candidates look alike and lie at regular distances.
- Fails where windows are connected by long vertical ledges, and takes signs of the size of a window for windows.

Not read, because I could not download a free PDF: [Jiang 2011](https://doi.org/10.1109/iccv.2011.6126285), [Schack 2012](https://doi.org/10.1109/igarss.2012.6351541), [Schack 2014](https://doi.org/10.1109/jstars.2014.2322394), [Wang 2018b](https://doi.org/10.1016/j.cad.2017.09.001), [Xue 2019](https://doi.org/10.1016/j.isprsjprs.2018.12.005).

## Discovering repeated objects in scans

### Shin 2010

*Unsupervised discovery of repetitive objects* ([link](https://doi.org/10.1109/robot.2010.5509914)).
PDF: `Shin2010_Unsupervised-discovery-of-repetitive-objects.pdf`.
Relevance: **high**.

- **Input:** single indoor laser scans of rooms (55 scans, 138 objects that occur more than once).
- **Mechanism:** cut the scan into smooth segments, describe each by spin images, distance histograms and shape factors, then grow two matching groups of segments side by side, so that each new pair must fit both in shape and in position; check the pair with ICP and look for further copies.
- Found 59% of the repeated objects and 68% of the object types, with 98% of what it reported being right.
- Allowing objects made of a single segment raised the find rate to 76% but dropped precision to 51%, because pieces of wall and floor match each other.
- Rule worth copying: accept a repeat only if at least two connected parts match in the same arrangement, for instance two roof faces or a roof and a dormer (second half my inference).
- Fails when there are too few points on the object or it ends up in one segment; the authors expected outdoor scenes to need merged scans for more density.

### Triebel 2010

*Segmentation and unsupervised part-based discovery of repetitive objects* ([link](https://doi.org/10.15607/rss.2010.vi.009)).
PDF: `Triebel2010_Segmentation-and-Unsupervised-Part-based-Discovery-of-Repetitive-Objects.pdf`.
Relevance: **medium**.

- **Input:** 50 indoor laser scans.
- **Mechanism:** cluster segments by shape into part types without giving the number of types (affinity propagation), link segments that are close together, and reason over both graphs: parts that often occur next to each other probably belong to the same kind of object.
- Gets segmentation and discovery from the same evidence, instead of segmenting first.
- Robust to the distance threshold; results are a label-entropy figure (about 1 for five classes), no precision or recall.
- **Limits:** assumes different objects are farther apart than a set distance, which adjoining houses are not (second half my inference).

### Shin 2016

*Unsupervised 3D object discovery and categorization for mobile robots* ([link](https://doi.org/10.1007/978-3-319-29363-9_4)).
PDF: `Shin2016_Unsupervised-3D-Object-Discovery-and-Categorization-for-Mobile-Robots.pdf`.
Relevance: **medium**.

- **Input:** 60 scans of four offices, 208 objects.
- **Mechanism:** runs the discovery per scan, then links the labels between scans with a third graph over object types, so that the same chair in two rooms gets one label.
- Leaving out background first (segments that do not stand out from their surroundings) raised precision from 44 to 84% and lowered recall from 83 to 74%.
- The two-level set-up carries over: find repeats within a row or block first, then link block types across the neighbourhood, instead of matching everything with everything (my inference).
- The authors give two reasons against one big scene: many more candidate types and no way to add data later.

### Kim 2012

*Acquiring 3D indoor environments with variability and repetition* ([link](https://doi.org/10.1145/2366145.2366157)).
PDF: `Kim2012_Acquiring-3D-indoor-environments-with-variability-and-repetition.pdf`.
Relevance: **high**.

- **Input:** single low-cost depth-camera scans of offices and auditoriums; each object type is first learned from 5 to 10 scans.
- **Mechanism:** an object is stored as a small graph of boxes, cylinders and radial parts with joints between them: a part may slide (change length), turn, or be an "attachment" that is present in some copies only; recognition matches single parts first, then checks the whole model and refines the segmentation.
- The clearest example so far of keeping variation between copies as part of the model instead of discarding it: an extension would be an attachment, a longer ridge a sliding part (second half my inference).
- Also reports change: what no model explains is flagged as new.
- Works with 1,000 to 3,000 points per scan; 0.2 s per model.
- Precision above 0.98 at recall above 0.9 when the types differ clearly; types of similar size get mixed up.
- **Limits:** types are learned beforehand, not discovered; objects closer than 10 cm are merged by the first segmentation.

### Nan 2012

*A search-classify approach for cluttered indoor scene understanding* ([link](https://doi.org/10.1145/2366145.2366156)).
PDF: `Nan2012_A-search-classify-approach-for-cluttered-indoor-scene-understanding.pdf`.
Relevance: **low**.

- **Input:** dense hand-held scans of cluttered rooms (1 mm accuracy).
- **Mechanism:** over-segment the scan, start from random triplets of patches and keep adding the neighbour that most raises the score of a trained classifier; then stretch templates part by part to fit and throw out patches that do not fit.
- Argues that segmentation and recognition depend on each other and should be interleaved.
- A seat that was scanned as one flat plane was taken for a table: again one plane is not enough evidence.
- **Limits:** needs about 1,000 labelled training objects and an upright direction; recognises categories and does not use repetition.

### Karpathy 2013

*Object discovery in 3D scenes via shape analysis* ([link](https://doi.org/10.1109/icra.2013.6630857)).
PDF: `Karpathy2013_Object-discovery-in-3D-scenes-via-shape-analysis.pdf`.
Relevance: **low**.

- **Input:** 58 indoor scenes as meshes from a depth camera, 1,836 segments of which 303 are objects.
- **Mechanism:** cut the scene several times with different thresholds and score every segment on compactness, symmetry, smoothness, convexity and recurrence (how close its ten most similar segments in other scenes are).
- Average precision 0.92 with training, 0.86 by simply averaging the scores.
- Leaving out recurrence only lowered it to 0.90, so recurrence is weak evidence on its own in this set-up, where many objects occur once.
- About a quarter of the objects were already lost in the segmentation.
- Useful idea: compare segments by a few shape numbers first, which took 0.1 s per scene, and align only promising pairs (second half my inference).

### Endres 2009

*Unsupervised discovery of object classes from range data using latent Dirichlet allocation* ([link](https://doi.org/10.15607/rss.2009.v.015)).
PDF: `Endres2009_Unsupervised-discovery-of-object-classes-from-range-data-using-latent-Dirichlet-allocation.pdf`.
Relevance: **low**.

- **Input:** 51 indoor laser scans with 121 objects of five types.
- **Mechanism:** describe every point by a small image of the surrounding normals, treat each segment as a "document" of such features, and let a topic model (latent Dirichlet allocation) find the types.
- 90% of segments grouped correctly on the harder set against 71% for clustering by histogram distance.
- Needs no distance measure between objects, but the number of types must be given.
- **Limits:** finds categories, not exact copies; assumes objects do not touch each other once floor and walls are removed, which a terrace breaks (second half my inference).

### Srivastava 2018

*Large scale novel object discovery in 3D* ([link](https://doi.org/10.1109/wacv.2018.00026)).
PDF: `Srivastava2018_Large-Scale-Novel-Object-Discovery-in-3D.pdf`.
Relevance: **low**.

- **Input:** depth-camera scenes.
- **Mechanism:** a network learns from known objects when two small patches belong to the same object; patches of unseen objects are then clustered.
- 69% of objects from classes not seen in training were recovered with at least 80% overlap.
- Finds separate objects, not repeats: the authors present independence from repetition as an advantage over Shin 2010.
- Low relevance: touching dwellings are the case it is not made for (my assessment).

### Abbeloos 2017

*3D object discovery and modeling using single RGB-D images containing multiple object instances* ([link](https://doi.org/10.1109/3dv.2017.00056)).
PDF: `Abbeloos2017_3D-Object-Discovery-and-Modeling-Using-Single-RGB-D-Images-Containing-Multiple-Object-Instances.pdf`.
Relevance: **high**.

- **Input:** one colour-and-depth image with two to nine copies of an object; 234 images.
- **Mechanism:** match keypoints within the image, form triplets of matches that agree in distances and angles, compute the movement each triplet implies, cluster the movements, merge the linked point sets into one model, and use that model to find the remaining copies.
- F1 0.97 over all images; 0.8 s per image; on images with pairs 0.97 against 0.47 for an image-only method.
- The model built from several copies is more complete than any single copy.
- Warning for terraces: it finds the largest recurring pattern, so three identical objects side by side became a model of two neighbours (Fig. 6a); a terrace could likewise give "two dwellings" as the unit (second half my inference).
- **Limits:** depends on colour keypoints (SIFT) that airborne points do not have; thresholds in millimetres.

### Huang 2012

*Point cloud matching based on 3D self-similarity* ([link](https://doi.org/10.1109/cvprw.2012.6238913)).
PDF: `Huang2012_Point-cloud-matching-based-on-3D-self-similarity.pdf`.
Relevance: **medium**.

- **Input:** point clouds of objects, and two airborne scans of the same part of Vancouver.
- **Mechanism:** describes a point by how similar the normals, curvature and intensity around it are to those at the point itself (288 numbers), then matches points between two clouds.
- Meant for aligning two scans, not for finding repeats, although the same descriptor could be matched within one cloud (second half my inference).
- On airborne data 49 to 55% of the matches were right, with normals alone doing best, so matches need a geometric check afterwards.
- The airborne sample had 100,000 points on 600 by 600 m, about 0.3 points per m2 (my arithmetic).

### Loiseau 2024

*Learnable Earth Parser: discovering 3D prototypes in aerial scans* ([link](https://doi.org/10.1109/cvpr52733.2024.02633)).
PDF: `Loiseau2024_Learnable-Earth-Parser-Discovering-3D-Prototypes-in-Aerial-Scans.pdf`.
Relevance: **high**.

- **Input:** airborne laser scans, seven scenes, 7.7 km2, 98 million points, at least 20 points per m2, from the French LiDAR HD programme.
- **Mechanism:** a network rebuilds each patch from at most 64 placed copies of six or fewer learned 3D prototypes, each moved, turned, tilted and stretched to fit; trained per scene without labels.
- Best reconstruction in 6 of 7 scenes among the methods compared, and class accuracy (mIoU) of 83% for the urban scene after naming the prototypes; also tested on DALES.
- Counting boats in a harbour was off by 7.4% on average.
- The only paper in the set that discovers repeated shapes in airborne data at the density of current national surveys; code and data are public.
- Limits for this topic: prototypes are stretched to fit, so they stand for "a building" and not for "this dwelling type"; no test of whether two buildings are the same; patches are reduced to a 64-cubed grid (first and last my reading).

### Mattausch 2014

*Object detection and classification from large-scale cluttered indoor scans* ([link](https://doi.org/10.1111/cgf.12286)).
**Not read in full**, because I could not download a free PDF: based on the abstract and on the summary that SciSpace gives.
Relevance: **medium** (as far as I can tell).

- Finds repeated objects in office scans of up to 198 million points without training data.
- **Mechanism:** turns the cloud into nearly flat patches, compares patches by their shape and by the patches around them, and groups those that are alike.
- Assumes that all copies stand the same way up; small objects with many faces go wrong.
- Working with flat patches would suit roofs (my inference).

Not read, because I could not download a free PDF: [Herbst 2011](https://doi.org/10.1109/iros.2011.6048714), [Niigaki 2015](https://doi.org/10.1109/3dv.2015.20), [Huang 2016](https://doi.org/10.1109/apsipa.2016.7820700).

## Model-based detection and pose voting

### Ballard 1981

*Generalizing the Hough transform to detect arbitrary shapes* ([link](https://doi.org/10.1016/0031-3203%2881%2990009-1)).
PDF: `Ballard1981_Generalizing-the-Hough-transform-to-detect-arbitrary-shapes.pdf`.
Relevance: **low**.
Version: the PDF is the 1979 technical report with the same title.

- The origin of voting for a shape of any form, in images; Khoshelham 2007 is the version for point clouds.
- **Mechanism:** a table stores, for every edge direction of the example, where the reference point lies from there; every edge point in the image votes, and peaks are the copies.
- Rotation and size only need a simple change to the table, but each adds a dimension to the votes.
- Tables of parts can be added up to one table for the whole object, and parts can get different weights.
- A reference point far from the shape makes small errors in direction grow into large errors in position (Fig. 10), so each part should have its own reference point nearby.
- **Limits:** explains the method with drawings only, without a test on real images.

### Lamdan 1988

*Geometric hashing: a general and efficient model-based recognition scheme* ([link](https://doi.org/10.1109/ccv.1988.589995)).
PDF: `Lamdan1988_Geometric-Hashing-An-Overview_Wolfson-Rigoutsos-1997-overview.pdf`.
Relevance: **low**.
Version: the PDF is a 1997 overview by Wolfson and Rigoutsos.

- Geometric hashing: looks up which known object a few points belong to, without trying the objects one by one.
- **Mechanism:** the points of every known object are stored in a table, relative to every possible pair of its own points; in a scene, two points are chosen as the frame and the others vote for an object and a pair.
- The fewer movements are allowed, the fewer points the frame needs: for a shift and a rotation in the plane, one point with a direction is enough.
- That is the case for upright houses seen from above, for example with the corner points of a roof (my inference).
- Frame points that are far apart are less sensitive to noise.
- Would only pay off with a library of many dwelling types (my assessment).
- **Limits:** needs points that are found again in every copy, and a check by alignment afterwards.

### Johnson 1999

*Using spin images for efficient object recognition in cluttered 3D scenes* ([link](https://doi.org/10.1109/34.765655)).
PDF: `Johnson1999_Using-spin-images-for-efficient-object-recognition-in-cluttered-3D-scenes.pdf`.
Relevance: **low**.

- Spin images: describes the surroundings of a point by how far other points lie from its normal and how high above its surface, so that rotation does not matter.
- **Input:** laboratory scans of piled-up small objects, and complete models of 20 objects.
- **Mechanism:** compares descriptions between scene and models, groups the matches that fit together, aligns, and keeps the pose with the largest overlap.
- Recognised 90% of the objects in 400 trials (83% with compressed descriptions); it kept working until about 70% of an object was hidden.
- Both sides of a symmetric object get similar descriptions, so this description should not tell a dwelling from its mirrored copy (last part my inference).
- **Limits:** assumes evenly spaced points and resamples the surfaces first, with cells as large as the point spacing; airborne data are not evenly spaced.

### Khoshelham 2007

*Extending generalized Hough transform to detect 3D objects in laser range data* ([link](https://www.isprs.org/proceedings/XXXVI/3-W52/final_papers/Khoshelham_2007.pdf)).
PDF: `Khoshelham2007_Extending-generalized-Hough-transform-to-detect-3D-objects-in-laser-range-data.pdf`.
Relevance: **medium**.

- Short TU Delft workshop paper that extends the generalised Hough transform to 3D, so that any shape can be searched for in a point cloud.
- **Mechanism:** for each surface direction of the example, stores the vectors to a reference point; every scan point then votes for where the reference point of a copy would be, and the peaks are the copies.
- **Limits:** no experiments at all, only the method and its cost.
- With unknown rotation and size there are seven unknowns, and the cost grows with the fourth power of the number of steps per unknown; without them the cost only grows with the number of points.
- For houses the size is fixed, they stand upright, and footprints give a few likely directions, so this becomes a cheap vote over position only (my inference).
- That makes it a candidate for a simple baseline: one example roof in, votes for the other roofs out (my assessment).

### Patterson 2008

*Object detection from large-scale 3D datasets using bottom-up and top-down descriptors* ([link](https://doi.org/10.1007/978-3-540-88693-8_41)).
PDF: `Patterson2008_Object-Detection-from-Large-Scale-3D-Datasets-Using-Bottom-Up-and-Top-Down-Descriptors.pdf`.
Relevance: **medium**.

- Detects cars in a vehicle-mounted scan of 220 million points with 1,221 cars, using 17 cars as examples.
- **Mechanism:** fast local descriptors propose places, then each candidate is aligned with each example and kept if enough points overlap.
- Reaches 92.4% precision and 74.1% recall; the second step removed about 1,200 false and 200 true candidates.
- Weighs each point by the inverse of the local density, because density depends on distance and angle to the scanner.
- The examples are similar to the targets but not identical, so the overlap test allows 30 cm and 35 degrees.
- Same pattern as Huang 2014 and Velizhev 2012: propose many places cheaply, then check each one by alignment (my comparison).

### Golovinskiy 2009

*Shape-based recognition of 3D point clouds in urban environments* ([link](https://doi.org/10.1109/iccv.2009.5459471)).
PDF: `Golovinskiy2009_Shape-based-recognition-of-3D-point-clouds-in-urban-environments.pdf`.
Relevance: **low**.

- Recognises small street objects in a scan of 6 square kilometres of Ottawa, from airborne and vehicle-mounted scanners together (954 million points).
- **Input:** about 1,000 objects labelled by hand as training data; buildings are removed as background.
- **Mechanism:** finds candidate places, cuts the object out, describes its shape and surroundings, and classifies it.
- Recognises 65% of the objects in the test area; the first steps find 92% of the objects, so most losses come in describing and classifying.
- Uses repetition only as context: a grid of where other objects of the same class usually stand relative to one of them, so that one parked car predicts the next one along the street.
- Adding this and the distance to the street raised precision from 59 to 64% and recall from 59 to 61%.
- The same idea could predict the next dwelling along a terrace (my inference).

### Rusu 2009

*Fast point feature histograms (FPFH) for 3D registration* ([link](https://doi.org/10.1109/robot.2009.5152473)).
PDF: `Rusu2009_Fast-Point-Feature-Histograms-FPFH-for-3D-registration.pdf`.
Relevance: **low**.

- FPFH, a widely used description of the shape around a point, and a way to align two scans with it.
- **Input:** points with normals; tested on the Stanford bunny and on two outdoor scans with about 45% overlap.
- **Mechanism:** counts the angles between the normal of a point and those of its neighbours, and mixes in the counts of the neighbours; random sets of points with similar descriptions then give a rough alignment, which is refined afterwards.
- Leaves out the distance between points, because it depends on the point density.
- Points on large flat surfaces all look the same and let the alignment slide; the remedy is to use only points that stay unusual at several search radii.
- On roofs that leaves ridges, corners and dormers (my inference).
- **Limits:** needs reliable normals, so enough points around every point.

### Drost 2010

*Model globally, match locally: efficient and robust 3D object recognition* ([link](https://doi.org/10.1109/CVPR.2010.5540108)).
PDF: `Drost2010_Model-globally-match-locally-Efficient-and-robust-3D-object-recognition.pdf`.
Relevance: **medium**.

- **Input:** 3D model of an object and a scan; tested on range scans with several objects per scene.
- **Mechanism:** describes every pair of points by their distance and three angles between normals and connecting line, stores all pairs of the model in a table, and lets pairs in the scene vote for a position of the model; votes are then clustered, so several copies can be found at once.
- 97.0% of objects with less than 84% of their surface hidden were found (85 s per object); 89.2% in 2 s per object with coarser sampling.
- Works on thinned clouds: a spacing of about 2.5 to 5% of the object size and under 2,000 points per scene.
- That is the attractive part for airborne data: a 10 m wide house would need points every 25 to 50 cm (my arithmetic).
- Needs reliable normals and a model; on a plain gable roof most pairs lie on the same plane and fix little (second half my inference).

### Tombari 2010

*Object recognition in 3D scenes with occlusions and clutter by Hough voting* ([link](https://doi.org/10.1109/psivt.2010.65)).
PDF: `Tombari2010_Hough-Voting-for-3D-Object-Recognition-under-Occlusion-and-Clutter_2012-journal-version.pdf`.
Relevance: **low**.
Version: the PDF is the 2012 journal version.

- Finds one or more copies of a known object by letting matched points vote for the object's centre.
- **Input:** a laser or stereo scan, and a model of the object.
- **Mechanism:** every matched point has its own small set of axes, so it knows where the centre of the object lies from there; each match votes for one place, and peaks are the copies.
- Because of these axes the votes are only over position, three numbers instead of six.
- Found more objects at the same precision than the two usual ways of checking matches (grouping matches that fit together, and clustering positions) on two sets with 188 and 200 tests.
- Best variant: count the neighbouring cells when looking for a peak, but use only the matches in the central cell for the alignment.
- On a smooth surface such axes are poorly defined, but a roof plane has the vertical and its slope direction as natural axes (my inference).
- **Limits:** needs a model and enough correct matches; tested on toys, and the tests only ask whether an object is in the scene, not how many copies there are.

### Papazov 2011

*An efficient RANSAC for 3D object recognition in noisy and occluded scenes* ([link](https://doi.org/10.1007/978-3-642-19315-6_11)).
PDF: `Papazov2011_An-Efficient-RANSAC-for-3D-Object-Recognition-in-Noisy-and-Occluded-Scenes.pdf`.
Relevance: **low**.

- Finds several known objects in one range scan without cutting up the scene first, even when most of an object is hidden.
- **Input:** a scan from one viewpoint, and models given as points with normals.
- **Mechanism:** describes pairs of points at one fixed distance by the angles of their normals, and stores the pairs of the model in a table; random pairs from the scene look up similar model pairs, and every match gives a complete position and orientation.
- A candidate is kept if enough of its points are confirmed by the scan and few of them block the view of measured points behind it; candidates that claim the same points compete, and the best one wins.
- Keeps only the 10% of model pairs that are rarest, because common pairs match everywhere; on a roof, pairs within one plane are the common ones and pairs between planes the useful ones (last part my inference).
- Better than spin images on 50 scans of four toys; one of the toys was always found, even when more than 91% of it was hidden.
- The time grows linearly with the number of scene points.
- **Limits:** checking the line of sight needs one known scanner position; tested on toy-sized objects only.

### Aldoma 2012a

*A global hypotheses verification method for 3D object recognition* ([link](https://doi.org/10.1007/978-3-642-33712-3_37)).
PDF: `Aldoma2012a_A-Global-Hypotheses-Verification-Method-for-3D-Object-Recognition.pdf`.
Relevance: **medium**.

- Decides which candidate detections to keep by judging them all together instead of one at a time.
- **Input:** a scene and a list of candidate objects with their positions, from any detection method.
- **Mechanism:** rewards measured points that are explained, and penalises model points without a measurement, points claimed by two objects, and unexplained points directly next to an accepted object on the same surface; a random search switches candidates on and off.
- Recognised 79.5% of the objects in 50 depth-camera scenes with 35 models, against 73.8% for the rule of Papazov 2011 and at most 84.1% with these candidates.
- Fine alignment also makes wrong candidates fit well locally, so a good fit alone does not prove a copy: with more alignment steps the false detections of the one-by-one rule went up.
- A terrace fits this idea well: dwellings may not overlap and should together cover the whole roof, so overlaps and leftover strips show a wrong division (my inference).
- Because dwellings lie in a row, the best division could be found exactly, without a random search (my inference).
- **Limits:** needs a model of every object.

### Velizhev 2012

*Implicit shape models for object detection in 3D point clouds* ([link](https://doi.org/10.5194/isprsannals-i-3-179-2012)).
PDF: `Velizhev2012_IMPLICIT-SHAPE-MODELS-FOR-OBJECT-DETECTION-IN-3D-POINT-CLOUDS.pdf`.
Relevance: **medium**.

- Finds cars and light poles in city scans from only one to five examples per class, by letting local shapes vote for the centre of the object.
- **Input:** 15 tiles of 100 by 100 m in Ottawa that combine airborne and vehicle-mounted scans, about 4 million points each.
- **Mechanism:** removes the ground and large flat surfaces, groups the remaining points, describes random points with spin images, and lets each one vote for an object centre through a dictionary of typical local shapes.
- Precision and recall are 0.68 and 0.71 for cars, and 0.72 and 0.82 for light poles; on the same test tiles it beats Golovinskiy et al. 2009 (for cars 0.66 and 0.70 against 0.50 and 0.62).
- Two changes that should carry over to airborne data: dividing the descriptor by the number of points, so that density matters less, and using the vertical as the reference direction (the carrying over is my inference).
- Random points worked better than carefully chosen distinctive points, which were unstable under noise and hidden parts.
- **Limits:** leaves out buildings and other large structures on purpose, and needs objects with a clear centre.

### Guo 2014

*3D object recognition in cluttered scenes with local surface features: a survey* ([link](https://doi.org/10.1109/tpami.2014.2316828)).
PDF: `Guo2014_3D-Object-Recognition-in-Cluttered-Scenes-with-Local-Surface-Features-A-Survey.pdf`.
Relevance: **medium**.

- Survey of recognising known objects in depth scans by local surface features; covers 29 ways to pick distinctive points and 38 ways to describe the surface around them, up to 2013.
- Every system has the same three phases: pick distinctive points, describe the surface around them, match against a model and verify.
- Global descriptions of a whole object are said to need the object to be cut out of the scene first; local ones handle hidden parts better. With footprints, whole-dwelling descriptions become possible (second half my inference).
- A position needs three matched points, or two with normals, or one with a full local frame; matches are then combined by one of seven schemes (consistency groups, pose clustering, interpretation trees, RANSAC, game theory, Hough voting, geometric hashing).
- Warns that methods with a fixed neighbourhood size find too few distinctive points on weakly curved surfaces, the normal case on roofs (second half my inference).
- Says that several popular descriptors (spin images, SHOT, point signatures) are sensitive to uneven point density or spacing.
- Thresholds for accepting a match are hard to set one object at a time; checking all candidates together against the scene is the better approach.
- Verification can also count model points that would hide scanned points as evidence against a match, the same empty-space test as in Thrun 2005 (comparison mine).
- Tables 1 to 5 are useful as an index; nothing on airborne data or on repeated objects without a model.

### Huang 2014

*Segmentation and matching: towards a robust object detection system* ([link](https://doi.org/10.1109/wacv.2014.6836082)).
PDF: `Huang2014_Segmentation-and-matching-Towards-a-robust-object-detection-system.pdf`.
Relevance: **low**.

- Finds known parts in laser scans of a cluttered industrial plant, with templates made from CAD models by a virtual scanner.
- **Input:** a terrestrial scan of over 15 million points and a library of part models.
- **Mechanism:** removes walls, pipes and edges with a trained classifier, cuts the rest into clusters, matches each cluster with each template, and keeps the pose with the largest overlap.
- The cutting is adaptive: only clusters that are still too large are cut again with a stricter distance, which found more parts than any single fixed distance.
- Judging a pose by how much of the surface overlaps worked better than by the number of matched features: in its example, 143 matches gave a worse fit than 108.
- Copies are found one by one through the library; nothing is learned from their number or their arrangement.

### Hinterstoisser 2016

*Going further with point pair features* ([link](https://doi.org/10.1007/978-3-319-46487-9_51)).
PDF: `Hinterstoisser2016_Going-Further-with-Point-Pair-Features.pdf`.
Relevance: **low**.

- Makes the voting method of Drost 2010 work in noisy and cluttered scenes; use this version rather than the original.
- **Mechanism:** pairs a point only with points close enough to lie on the same object, lets each vote also count for the neighbouring cells to absorb noise, and allows each combination to vote only once.
- The last rule stops background surfaces from collecting many identical votes; large roof planes would cause the same problem (last part my inference).
- Absorbing noise gave 43% of the improvement over Drost, the choice of pairs 41%, and better thinning of the points 16%.
- Recognised 76.3% of the objects in a set with many hidden parts, against 73.6% for the best earlier method, which also used colour; about six times faster than Drost.
- **Limits:** needs a model of the object; the final check compares with a depth image from a known camera position.

### Vidal 2018

*A method for 6D pose estimation of free-form rigid objects using point pair features on range data* ([link](https://doi.org/10.3390/s18082678)).
PDF: `Vidal2018_A-Method-for-6D-Pose-Estimation-of-Free-Form-Rigid-Objects-Using-Point-Pair-Features-on-Range.pdf`.
Relevance: **low**.

- The most accurate version of Drost 2010's voting among the papers here, best of 16 methods on seven public sets with depth images.
- **Mechanism:** thins the points by merging only neighbours with a similar surface direction, so edges keep their points and flat areas lose most; then votes like Drost, looks up neighbouring cells only where noise may have shifted a pair, and checks the outline of the object at the end.
- Found 79.5% of the objects on average, against 68.1% for the original method; about one second per object.
- The new way of thinning the points improved the result clearly, while handling noise in the look-up added less than 1%; in Hinterstoisser 2016 noise handling was the most important step.
- Flat surfaces without features fit anywhere, so the outline has to match too.
- For a terrace this means that a roof plane alone does not fix the position along the row; only edges, chimneys, dormers and party walls do (my inference).
- **Limits:** needs a model of the object and one known camera position.

### Schnabel 2007

*Efficient RANSAC for point-cloud shape detection* ([link](https://doi.org/10.1111/j.1467-8659.2007.01016.x)).
PDF: `Schnabel2007_Efficient-RANSAC-for-PointCloud-Shape-Detection.pdf`.
Relevance: **medium**.

- The standard way to cut a point cloud into planes, spheres, cylinders, cones and tori; a building block, not a method for repetition.
- **Input:** unordered points with normals.
- **Mechanism:** draws three nearby points, fits each type of shape, and keeps the shape that explains the most connected points; then removes those points and starts again.
- Two tricks make it fast: the points of a sample are drawn close together, and candidates are first scored on a random part of the data.
- Found 372 shapes in a scan of 1.9 million points in about a minute, and the roof planes of two church spires in a very noisy part of a scan.
- Found a sphere with 10% noise and 80% stray points; above 20% noise it became unreliable.
- **Limits:** small and narrow shapes are the first to be lost in noise, because their normals become unreliable; the distance, the angle and the smallest shape size have to be set per scan.
- For airborne data this means that dormers and chimneys fail before the main roof planes do (my inference).

### Li 2011a

*GlobFit* ([link](https://doi.org/10.1145/1964921.1964947)).
PDF: `Li2011a_GlobFit-consistently-fitting-primitives-by-discovering-global-relations.pdf`.
Relevance: **medium**.

- GlobFit: takes the shapes that Schnabel 2007 finds and makes the relations between them exact, such as parallel, at right angles, in one plane, or of equal length.
- **Input:** scans of machine parts with 100,000 to 841,000 points and 21 to 56 shapes.
- **Mechanism:** lists possible relations, starts with the most certain ones, drops those that are redundant or contradict each other, and then refits all shapes together under the relations that are left.
- Its starting point is that shapes that are nearly aligned are probably exactly aligned.
- Relations to large shapes also steady the small ones, which are unreliable on their own (Fig. 10).
- Useful after detection: equal widths, ridge heights and roof slopes along a terrace could be made exactly equal, which is what a parametric model needs (my inference).
- The same step can erase a real small difference between two houses, so check the leftover error per dwelling (my inference); the authors note that differences from the regular form can reveal defects.
- **Limits:** took 4 to 15 minutes per object, and the number of possible relations can grow with the fourth power of the number of shapes; fails to find all relations when the data are poor (Fig. 16); not tested on buildings.

### He 2017

*A 3D object detection and pose estimation pipeline using RGB-D images* ([link](https://doi.org/10.48550/arXiv.1703.03940)).
PDF: `He2017_A-3D-object-detection-and-pose-estimation-pipeline-using-RGB-D-images.pdf`.
Relevance: **low**.

- Finds several copies of a known object in colour and depth images, for robots that pick parts from a bin.
- **Mechanism:** compares the image with 12,960 views of the object; matches at nearly the same place and distance are grouped into one copy, duplicates are removed, and each copy is aligned and checked by overlap.
- Groups that belong to a real object contain many more matches than false ones, so group size is a cheap first filter.
- F1 of 0.56 on average over six objects, against 0.51 for Drost 2010 and 0.63 for the best method in the comparison.
- **Limits:** works on images from a camera nearby; nothing to take over for airborne data except the order of the steps (my assessment).

Not read, because I could not download a free PDF: [Mian 2006](https://doi.org/10.1109/tpami.2006.213), [Knopp 2010](https://doi.org/10.1007/978-3-642-15567-3_43), [Aldoma 2012b](https://doi.org/10.1109/mra.2012.2206675), [Salti 2014](https://doi.org/10.1016/j.cviu.2014.04.011), [Birdal 2015](https://doi.org/10.1109/3dv.2015.65), [Erdős 2015](https://doi.org/10.1016/j.cirp.2015.04.026), [Qiu 2016](https://doi.org/10.1109/3dv.2016.29), [Lopez 2023](https://doi.org/10.1016/j.autcon.2023.105116).

## Multi-instance registration and model fitting

### Toldo 2008

*Robust multiple structures estimation with J-linkage* ([link](https://doi.org/10.1007/978-3-540-88682-2_41)).
PDF: `Toldo2008_Robust-Multiple-Structures-Estimation-with-J-Linkage.pdf`.
Relevance: **low**.

- J-linkage: fits several lines, circles or planes to one set of points at once, without being told how many there are.
- **Mechanism:** makes thousands of random candidate models, describes every point by the candidates it fits, and keeps merging the points that agree until no two groups share a candidate.
- Finding models one after the other went wrong when models crossed or when half of the points were stray; with 11 crossing lines and 50% stray points only J-linkage was right.
- Was also the only method to find the right planes in a photo-based point cloud of a church, with 9 to 1,692 points per plane.
- The only setting is the distance up to which a point fits.
- Could group matches between roofs into dwellings, with a shift as the model (my inference), but its successor T-linkage found almost no copies when only 2% of the matches per copy were right (Yuan 2022).
- **Limits:** tested on small sets with 50 points per model.

### Isack 2011

*Energy-based geometric multi-model fitting* ([link](https://doi.org/10.1007/s11263-011-0474-7)).
PDF: `Isack2011_Energy-Based-Geometric-Multi-model-Fitting.pdf`.
Relevance: **low**.

- PEARL: fits several models at once by asking which division of all points is best as a whole.
- **Mechanism:** gives every point to a model and adds up three costs: how badly the points fit, how often neighbouring points belong to different models, and a fixed price per model; starts from many random models, then keeps dividing the points and refitting until nothing changes.
- Shows why taking the model with the most points first can go wrong: with more noise, a random model collects more points than a right one.
- Found a roof with only 13 matched points next to walls with 786 and 581, in a pair of photos.
- The three costs translate well to a terrace: a roof part should fit the type of dwelling, neighbouring parts should belong to the same dwelling, and there should be few types (my inference).
- **Limits:** got the number of moving objects right in only 15 of 26 tests, and when the number was wrong, so was most of the rest; on a common test set it did worse than searching one by one (15.1% against 11.1% wrong points, Kluger 2020).

### Magri 2014

*T-linkage: a continuous relaxation of J-linkage for multi-model fitting* ([link](https://doi.org/10.1109/cvpr.2014.505)).
PDF: `Magri2014_T-Linkage-A-Continuous-Relaxation-of-J-Linkage-for-Multi-model-Fitting.pdf`.
Relevance: **low**.

- T-linkage: J-linkage (Toldo 2008) in which a point can fit a candidate model more or less, instead of yes or no.
- **Mechanism:** the fit falls off gradually with distance; points with similar preferences are merged as in J-linkage, and groups so small that they could be chance are dropped.
- Lower errors than J-linkage, and less sensitive to the distance setting.
- Reached 5.3% wrongly assigned points when finding planes in image pairs, but with the settings tuned for every data set; with one fixed setting the error was 54.8% on a larger set of the same kind (Barath 2019).
- So results of such methods say little unless the settings were fixed beforehand (my assessment).
- **Limits:** models with few points are thrown away as chance; tested on images and simple shapes.

### Barath 2019

*Progressive-X: efficient, anytime, multi-model fitting algorithm* ([link](https://doi.org/10.1109/iccv.2019.00388)).
PDF: `Barath2019_Progressive-X-Efficient-Anytime-Multi-Model-Fitting-Algorithm.pdf`.
Relevance: **low**.

- Progressive-X: finds several models one by one, but divides all points again after every new model.
- **Mechanism:** looks for the model that explains the most points that are still unexplained, skips it if it overlaps too much with what was already found, then assigns all points again, refits, and drops models that have become unnecessary.
- Stops when the chance of having missed a model with enough points is small, so the number of models need not be known.
- Best of six methods on images with one fixed setting per type of problem; on laser scans of traffic signs with up to 52,445 points it still put 33.7% of the points in the wrong plane or cylinder.
- Its time grows linearly with the number of points, where the others grow quadratically: 9 seconds against 1,400 or more on those scans.
- The same order suits a terrace: find the most common dwelling, look for the next type in what is left, and let the borders shift in between (my inference).
- **Limits:** needs a distance setting and a penalty for every extra model.

### Kluger 2020

*CONSAC: robust multi-model fitting by conditional sample consensus* ([link](https://doi.org/10.1109/cvpr42600.2020.00469)).
PDF: `Kluger2020_CONSAC-Robust-Multi-Model-Fitting-by-Conditional-Sample-Consensus.pdf`.
Relevance: **low**.

- CONSAC: finds several models one after the other, with a network that has learned where to look next.
- **Mechanism:** the network gives every point a weight that depends on what has been explained already, and random samples are drawn with these weights.
- Can be trained without labels, by rewarding the number of explained points.
- Put 5.2% of the points in the wrong plane in image pairs, against 6.9% for Barath 2019.
- The plain version, searching one by one and removing the points each time, came third to fourth and beat most of the methods that fit everything at once; the authors note that this goes against the common view (and against Toldo 2008).
- **Limits:** tested on images only; for copies of an object in point clouds its F1 was 54.4%, against 74.2% for the method of Yuan 2022.

### Avetisyan 2019

*Scan2CAD: learning CAD model alignment in RGB-D scans* ([link](https://doi.org/10.1109/cvpr.2019.00272)).
PDF: `Avetisyan2019_Scan2CAD-Learning-CAD-Model-Alignment-in-RGB-D-Scans.pdf`.
Relevance: **medium**.

- Places furniture models from a library in indoor scans; the source of the Scan2CAD data that most papers on multi-instance registration use.
- **Input:** 1,506 scans made with a depth camera, with 14,225 hand-placed copies of 3,049 models.
- **Mechanism:** a network predicts for distinctive points in the scan where they lie on the model, and an optimisation then finds position, rotation and a separate stretch in three directions.
- The stretch is needed because a library model never fits exactly; for dwellings of one type that differ in width or depth the same three numbers could be used (last part my inference).
- Placed 31.7% of the objects correctly; with the hand-made description of Rusu 2009 it was 4.5%, because a clean model and a noisy scan look different up close.
- That speaks for comparing scanned roofs with scanned roofs, not with an ideal model (my inference).
- About 28% of the models look the same after some rotation, and the score has to allow for that; otherwise correct results count as wrong.
- **Limits:** needs a library and training data; indoors, at a resolution of 3 cm.

### Tang 2022

*Multi-instance point cloud registration by efficient correspondence clustering* ([link](https://doi.org/10.1109/cvpr52688.2022.00655)).
PDF: `Tang2022_Multi-instance-Point-Cloud-Registration-by-Efficient-Correspondence-Clustering.pdf`.
Relevance: **medium**.

- **Input:** one scan or model of an object and a scene with several copies; made-up scenes, indoor scans with CAD furniture, table-top depth scans.
- **Mechanism:** starts from a list of possible point matches; two matches belong to the same copy if the distance between their points is the same in both clouds; matches that agree with the same others are grouped, and one position is fitted per group, so the number of copies need not be known.
- F1 of 97% when 10 to 50% of the matches were wrong, 69% at 70 to 90% wrong and 23% above 90% wrong (made-up matches, up to 20 copies).
- With matches from learned point features it fell to 52% on made-up scenes and 27% on indoor scans, because 94% and 76% of the matches were wrong.
- The authors name the point features as the bottleneck, not the grouping.
- The equal-distance test is simple and suits rigid house types, but it needs recognisable points, and a roof offers few beyond ridge ends, corners and chimneys (second half my inference).
- Code is public.

### Yuan 2022

*PointCLM: a contrastive learning-based framework for multi-instance point cloud registration* ([link](https://doi.org/10.1007/978-3-031-20077-9_35)).
PDF: `Yuan2022_PointCLM-A-Contrastive-Learning-based-Framework-for-Multi-instance-Point-Cloud-Registration.pdf`.
Relevance: **medium**.

- PointCLM: finds all copies of a given object from a list of point matches, with a small network that learns which matches belong together.
- **Input:** a model, a scene, and 1,000 point matches between them, most of them wrong.
- **Mechanism:** the network gives matches of the same copy a similar description; matches without similar neighbours are thrown away, and the rest is clustered, which also gives the number of copies.
- F1 of 74.2% on Scan2CAD, against 67.1% for Tang 2022 with the same matches.
- Throwing away bad matches mattered most: without that step the F1 fell to 42.9%, without the learned descriptions only to 70.4%.
- So the version without training already beats Tang 2022 here.
- Copies that stand close together were the hard case: Tang 2022 missed two tables that stood mixed together, and some of three chairs close to each other; in a terrace all copies touch (last part my inference).
- **Limits:** needs a model of the object; tested with 5 to 10 copies in made-up scenes and mostly 2 to 5 in indoor scans, and a copy counts as found within 15 degrees and 0.1 of its true position.

### Yu 2024

*Learning instance-aware correspondences for robust multi-instance point cloud registration in cluttered scenes* ([link](https://doi.org/10.1109/cvpr52733.2024.01854)).
PDF: `Yu2024_Learning-Instance-Aware-Correspondences-for-Robust-Multi-Instance-Point-Cloud-Registration-in.pdf`.
Relevance: **medium**.

- MIRETR: finds all copies of a given object with a network that first works out which scene points belong to the same copy.
- **Input:** a model and a scene as point clouds.
- **Mechanism:** describes every patch of the scene using only patches that it expects to be in the same copy, and repeats this a few times; every matched patch then gives its own candidate copy, and similar candidates are merged.
- Points from outside the copy spoil the description: with the whole scene as context the F1 on a set with piles of parts was 11.0%, without the mask 24.8%, and with the mask 39.8%.
- For houses, a footprint could serve as this mask for free (my inference).
- Matching matters more than grouping: with the same grouping method (Tang 2022), the F1 on Scan2CAD went from 82.1% with older matches to 92.6% with these.
- On object types it had not seen in training the F1 was 94.4%, but on synthetic scenes.
- **Limits:** needs training with known positions; even so it finds only 38.5% of the copies in piles of shiny parts.

### Zhang 2024a

*3D focusing-and-matching network for multi-instance point cloud registration* ([link](https://doi.org/10.48550/arXiv.2411.07740)).
PDF: `Zhang2024a_3D-focusing-and-matching-network-for-multi-instance-point-cloud-registration.pdf`.
Relevance: **medium**.

- **Input:** a CAD model and a scene; indoor scans with furniture (2,184 pairs) and bins full of shiny metal parts (4,880 pairs).
- **Mechanism:** a network first finds the centre of every copy, cuts out a ball around it, and then aligns the model with each piece separately, hiding points that do not belong to the copy.
- F1 of 94.8% on indoor scans and 48.6% in the bins, against 93.4% and 39.8% for the best earlier method; given the true centres it still reached only 57.4% in the bins.
- In its table the method of Tang 2022 scores 92.6% on indoor scans, against 27% in Tang's own paper: other features and another test split, so the features decide the result (second half my inference).
- Splitting "find all copies" into "find the places, then compare one by one" fits houses well, because footprints already give the places (my inference).
- **Limits:** needs training scenes with known positions.

### Han 2025

*MRG: a multi-robot manufacturing digital scene generation method using multi-instance point cloud registration* ([link](https://doi.org/10.48550/arXiv.2501.02041)).
PDF: `Han2025_MRG-a-multi-robot-manufacturing-digital-scene-generation-method-using-multi-instance-point.pdf`.
Relevance: **low**.

- Places digital models of robots in a laser scan of a car factory, to build a digital twin; one of the few multi-instance papers with large real scans.
- **Input:** a model of each robot type and a scan of the workshop, thinned to 5 cm.
- **Mechanism:** a network predicts for every patch which neighbours belong to the same robot, describes the patch with those only, grows matched patches into complete candidates, and merges duplicates; very close to the design of Yu 2024.
- F1 of 73.9% in the workshop, where an error of up to 20 cm and 15 degrees counts as correct, against 58.5% for Yuan 2022 and 55.7% for Tang 2022.
- With more copies in a scene the two older methods got worse and this one did not (Fig. 12).
- Measuring overlap as distance to the surface instead of to the nearest point helped a little (from 71.4% to 73.9%).
- **Limits:** preprint; trained on 70% of its own scenes; does not compare itself with Yu 2024.

### Yang 2024

*3D registration in 30 years: a survey* ([link](https://doi.org/10.48550/arXiv.2412.13735)).
PDF: `Yang2024_3D-Registration-in-30-Years-A-Survey.pdf`.
Relevance: **medium**.

- Survey of 30 years of aligning point clouds, covering rough and fine alignment of two clouds, many clouds at once, different scales or sensors, and many copies of one object in a scene.
- Section 7.4 is the overview of the multi-instance methods in this map, and sorts them into point-pair voting, fitting several models at once or one by one, and learned methods.
- Merging the copies of a dwelling is the same task as merging scans of one object (its sections 5 and 6), with copies in place of scans (my inference).
- For that task it describes two families: methods that use all points are accurate but slow, and methods that only adjust the pairwise alignments to each other are fast but spread the errors instead of removing them.
- A variant that suits copies is the meta-shape: all scans are aligned to one shared shape, which is updated after each round (first half my inference).
- Iterative closest point is still the standard for fine alignment, and learned methods are rare there.
- Very uneven point density between clouds is named as an unsolved difficulty, as are cases with very few correct matches.
- Lead for upright buildings: Cai et al. 2019 solve the alignment of terrestrial scans with only four unknowns, a shift and a rotation about the vertical (cited in this survey, not read).
- No airborne data among the test sets it lists.

Not read, because I could not download a free PDF: [Tuzel 2005](https://doi.org/10.1109/iccv.2005.226), [Zhao 2026](https://doi.org/10.1109/tcsvt.2026.3662392), [Cao 2022](https://doi.org/10.1016/j.cad.2021.103164).

## Bin picking and industrial scenes

### Liu 2012

*Fast object localization and pose estimation in heavy clutter for robotic bin picking* ([link](https://doi.org/10.1177/0278364911436018)).
PDF: `Liu2012_Fast-object-localization-and-pose-estimation-in-heavy-clutter-for-robotic-bin-picking.pdf`.
Relevance: **low**.

- Finds parts in a pile for a robot by comparing outlines with drawings made from the CAD model.
- **Input:** photos from a camera with eight flashes, which shows the edges where the depth jumps.
- **Mechanism:** turns the edges into straight lines, slides each of 300 drawings along the longest lines, and scores both the distance and the direction of the lines.
- Fails in 5% of the cases in artificial piles, against 24% when only the distance counts.
- In real piles it finds 95% of the parts and the robot picks up 94%; one of the two main causes of failure is that the part looks almost the same upside down.
- Descriptions of single points do badly on such parts, because they consist mostly of flat faces with few striking points.
- Roofs have the same problem and the same way out: compare ridges, eaves and dormer edges, with their directions (my inference).
- With 300 lines instead of 11,500 edge points it is about 40 times faster.
- **Limits:** close-range photos, and the distance to the pile must be known roughly.

### Hodan 2017

*T-LESS: an RGB-D dataset for 6D pose estimation of texture-less objects* ([link](https://doi.org/10.1109/wacv.2017.103)).
PDF: `Hodan2017_T-LESS-An-RGB-D-Dataset-for-6D-Pose-Estimation-of-Texture-Less-Objects.pdf`.
Relevance: **low**.

- T-LESS: a test set with 30 plain industrial parts, many of them symmetric or similar, and some part of another.
- **Input:** depth images and photos of 20 table scenes with several copies per part, and a CAD model of every part.
- The same method finds 67% of the parts here and 95% in an older, easier set.
- Parts that resemble another part are found least often, and the share found falls in step with the visible surface.
- Variants of one dwelling type will cause the same confusion, so a test should contain them and score them separately (my inference).
- Measures the distance to the nearest point of the model, so that two positions that look the same both count as right; a gabled roof needs such a measure as well (last part my inference).
- **Limits:** objects of 6 to 22 cm at less than a metre.

### Drost 2017

*Introducing MVTec ITODD: a dataset for 3D object recognition in industry* ([link](https://doi.org/10.1109/iccvw.2017.257)).
PDF: `Drost2017_Introducing-MVTec-ITODD-A-Dataset-for-3D-Object-Recognition-in-Industry.pdf`.
Relevance: **low**.

- ITODD: a test set with 28 industrial parts in over 800 scenes, with about 3,500 known positions.
- Compares voting with point pairs (Drost 2010), the same with edges, plane and cylinder fitting, and a method on photos, all with fixed settings.
- Voting with surfaces and edges is best: the first answer is right in 68% of the scenes, against 33% for shape fitting.
- Finding all copies is much harder than finding one: 50% against 68%.
- Very flat parts are among the hardest (15 and 24%), and adding edges helps them (23 and 37%); roofs are flat too, so their edges should take part in the matching (last part my inference).
- An answer counts as right only if no point of the model lies further off than 5% of its size, which is a stricter test than overlap.
- **Limits:** parts of 2 to 27 cm, scanned with an accuracy of 0.1 to 2 mm.

### Bregier 2017

*Symmetry aware evaluation of 3D object detection and pose estimation in scenes of many parts in bulk* ([link](https://doi.org/10.1109/iccvw.2017.258)).
PDF: `Bregier2017_Symmetry-Aware-Evaluation-of-3D-Object-Detection-and-Pose-Estimation-in-Scenes-of-Many-Parts-in.pdf`.
Relevance: **medium**.

- A way to score the finding of many identical parts when the parts are symmetric, with a test set of parts in a pile.
- Measures the smallest average shift that moves one position onto the other, over all positions that are the same because of symmetry.
- The usual measure (distance to the nearest point) accepts a cup that stands upside down; this one does not.
- Adding up the votes for positions that are the same by symmetry nearly doubled the score of plain voting with point pairs (best three answers), and still added 18% when the candidates were checked afterwards.
- Checking the 20 best candidates against the raw data raised the scores by about 60%, so this second step is worth its time.
- For a gabled roof the votes for a dwelling and for the same dwelling turned by 180 degrees should be added in the same way; which side is the front then has to come from other data, which matters as soon as walls are copied (my inference).
- **Limits:** parts under a camera; speed not measured.

### Hodaň 2018

*BOP: benchmark for 6D object pose estimation* ([link](https://doi.org/10.1007/978-3-030-01249-6_2)).
PDF: `Hodaň2018_BOP-Benchmark-for-6D-Object-Pose-Estimation.pdf`.
Relevance: **medium**.

- BOP: compares 15 methods for placing known objects, run by their own authors with fixed settings on seven test sets.
- Voting with point pairs wins (75, 72 and 68% of the objects placed correctly), ahead of comparing with stored views (67%), learned methods (55% at best) and matching of local descriptions (54% at best).
- Among the local descriptions, spin images reach 37% and SHOT 16%.
- Local descriptions and learned methods do worst on plain parts that resemble each other, which is what roofs are (last part my inference).
- Answers are nearly always either good or completely wrong, so a simple check on fit can sort them (last part my inference).
- Adding edges improved plain point pairs from 68 to 72%.
- All methods lose much when even a small part of the object is hidden.
- **Limits:** the state of 2018, with one object of each kind to be found; later learned methods are not in it.

### Kleeberger 2019

*Large-scale 6D object pose estimation dataset for industrial bin-picking* ([link](https://doi.org/10.1109/iros40897.2019.8967594)).
PDF: `Kleeberger2019_Large-scale-6D-Object-Pose-Estimation-Dataset-for-Industrial-Bin-Picking.pdf`.
Relevance: **low**.

- A test set of ten industrial parts in piles: 520 real scenes and 206,000 artificial ones.
- Gives for every copy its position, its visible share and which points belong to it.
- Real scenes were labelled by taking the parts out one by one and fitting the model to each part that had gone.
- A network trained on the artificial scenes only also works on the real ones, according to another paper that they cite.
- Artificial airborne scans of invented rows of dwellings could provide training or test data in the same way (my inference).
- **Limits:** a data set only, without a comparison of methods.

### Dong 2019

*PPR-Net: point-wise pose regression network for instance segmentation and 6D pose estimation in bin-picking scenarios* ([link](https://doi.org/10.1109/iros40897.2019.8967895)).
PDF: `Dong2019_PPR-Net++-Accurate-6-D-Pose-Estimation-in-Stacked-Scenarios_2021-journal-version.pdf`.
Relevance: **low**.
Version: the PDF is the later journal version, PPR-Net++.

- PPR-Net++: a network that finds the position of every visible copy of one known part in a pile.
- **Input:** depth data, and simulated piles made with the CAD model of the part for training.
- **Mechanism:** every point predicts the centre and the direction of the part it belongs to; points whose predicted centres lie close together form one part, and only the most reliable of them decide its position.
- Scores 90% on average on eight simulated parts, against 26% for voting with point pairs (Drost 2010) and 33% for comparing with stored views (my averages of Table II).
- Trained on simulated piles only, it still scores 98 and 99% on two real parts.
- A toy brick, the plainest shape in the set, is by far the hardest (47%); roofs are plain shapes too (last part my inference).
- The distance within which centres count as one part differs per part and per data set, so the authors derive it from the spread measured on a single part instead of choosing it by hand.
- **Limits:** needs the CAD model and a faithful simulation of the sensor beforehand (last part my reading).

### Yang 2021

*ROBI: a multi-view dataset for reflective objects in robotic bin-picking* ([link](https://doi.org/10.1109/iros51168.2021.9635871)).
PDF: `Yang2021_ROBI-A-Multi-View-Dataset-for-Reflective-Objects-in-Robotic-Bin-Picking.pdf`.
Relevance: **low**.

- ROBI: a test set of seven shiny metal parts in bins, seen from many sides with an expensive and a cheap camera.
- Voting with point pairs does badly on single views, because shiny parts leave gaps in the depth data.
- Merging many views first improves it greatly, and with complete, accurate data the same method is almost perfect.
- So the quality of the data matters more here than the method (my reading).
- For airborne data this argues for merging all strips and flight years before looking for copies (my inference).
- **Limits:** parts of 2 to 8 cm; results are only given as bar charts.

### Xu 2022

*FPCC: fast point cloud clustering-based instance segmentation for industrial bin-picking* ([link](https://doi.org/10.1016/j.neucom.2022.04.023)).
PDF: `Xu2022_FPCC-Fast-point-cloud-clustering-based-instance-segmentation-for-industrial-bin-picking.pdf`.
Relevance: **medium**.

- FPCC: a network that separates touching copies of one part in a pile.
- **Input:** points without colour; trained on simulated piles of the same part, about ten hours per part.
- **Mechanism:** the network scores how close each point lies to the centre of its part; the best-scoring points, at least one part size apart, become the centres, and every other point joins the centre with the most similar description, unless it lies further away than the part is large.
- Finds 49 to 70% of the copies in real scans, and 54 to 90% of its answers are right (at least half overlap).
- When all objects are of the same kind, knowing the kind of each point does not help; Wang 2018a finds only 15 to 29% here, and Jiang 2020 37 to 46%.
- The known size matters a lot: with a limit that is 20% too large, the share of right answers falls from 58 to 11% for one part and from 54 to 29% for another.
- In a terrace all dwellings touch and are of the same kind too, and the width of a dwelling, which footprints can give, plays the role of this size (my inference).
- **Limits:** fails on shapes with an empty centre, such as rings.

### Labbé 2022

*MegaPose: 6D pose estimation of novel objects via render & compare* ([link](https://doi.org/10.48550/arXiv.2212.06870)).
PDF: `Labbé2022_MegaPose-6D-Pose-Estimation-of-Novel-Objects-via-Render-Compare.pdf`.
Relevance: **low**.

- MegaPose: finds the exact position of an object that the network has never seen, from a photo and a CAD model.
- **Mechanism:** draws the model in 520 positions, lets a network choose the drawing that looks most like the photo, and then corrects the position in five steps by comparing new drawings with the photo.
- Trained on 2 million artificial images of about 20,000 objects; variety matters, because with 110 objects it scores 48% instead of 62%.
- Scores 57% on seven test sets, against 75% for the best method that was trained on the objects themselves.
- Most failures come from the first rough position, not from the correction.
- A network that gets the model as input needs no new training per object; for dwellings this would mean comparing a simulated scan of a type with the real points (my inference).
- **Limits:** needs photos, and must be told where in the photo the object is.

### Wen 2024

*FoundationPose: unified 6D pose estimation and tracking of novel objects* ([link](https://doi.org/10.1109/cvpr52733.2024.01692)).
PDF: `Wen2024_FoundationPose-Unified-6D-Pose-Estimation-and-Tracking-of-Novel-Objects.pdf`.
Relevance: **low**.

- FoundationPose: finds the position of an object that the network has never seen, with a CAD model or with about 16 photos of the object.
- **Input:** a photo with depth, in which the object has already been found.
- **Mechanism:** draws the object in many positions, corrects each of them, and then compares all candidates with each other to choose the best.
- Scores 83% on three test sets, against 59% for MegaPose (Labbé 2022) and 80% for the best method that was trained on the objects themselves.
- Without a CAD model it first builds its own model from the photos, and 12 photos are already enough.
- In the same way a model built from a few well-measured dwellings could be used to find the others (my inference).
- Comparing the candidates with each other, instead of scoring them one by one, helps a little (91.5 against 89.1%).
- **Limits:** needs photos and training on about a million artificial scenes; one object at a time.

### Lin 2024

*SAM-6D: segment anything model meets zero-shot 6D object pose estimation* ([link](https://doi.org/10.1109/cvpr52733.2024.02636)).
PDF: `Lin2024_SAM-6D-Segment-Anything-Model-Meets-Zero-Shot-6D-Object-Pose-Estimation.pdf`.
Relevance: **low**.

- SAM-6D: finds all copies of an object that the network has never seen, in a photo with depth.
- **Mechanism:** a ready-made network cuts out everything that could be an object; each piece is compared with drawings of the model on kind, appearance and size; then the points of the piece are matched with the model, first roughly and then finely.
- Places 70% correctly on seven test sets, against 63% for MegaPose (Labbé 2022) with other cut-outs.
- Checking the size adds more than checking the appearance (score of the cut-outs 46.7 and 45.0%, from 44.0% without either).
- The rough step cannot be left out: the fine step alone scores 40%, the rough step alone 78% and both together 85%.
- Points without a partner may be matched with "nothing", which suits copies that overlap only partly, such as a dwelling with an extension (last part my inference).
- **Limits:** the cut-outs need a photo; household and factory objects only.

### Huang 2013

*Detecting objects in scene point cloud: a combinational approach* ([link](https://doi.org/10.1109/3dv.2013.31)).
PDF: `Huang2013_Detecting-Objects-in-Scene-Point-Cloud-A-Combinational-Approach.pdf`.
Relevance: **low**.

- Finds known parts such as valves and flanges in a laser scan of an industrial site with 25 million points.
- **Mechanism:** labels every point as plane, pipe, edge or other, after training on about 75 hand-picked pieces; removes the large planes and pipes, groups what is left, and compares each group with the CAD models.
- The CAD models are first turned into points as a scanner would see them, without hidden surfaces.
- When a group holds several parts, the part that was found is removed and the rest is searched again.
- Finds 62 of 127 parts of 33 kinds, with 35 wrong answers.
- Taking out everything plain leaves 22% of the points; on roofs the same step would leave chimneys and dormers, which set one dwelling type apart from another (last part my inference).
- **Limits:** needs CAD models; half of the parts are missed.

### Corsia 2020

*Large scale 3D point cloud modeling from CAD database in complex industrial environments* ([link](https://doi.org/10.5194/isprs-archives-xliii-b2-2020-391-2020)).
PDF: `Corsia2020_LARGE-SCALE-3D-POINT-CLOUD-MODELING-FROM-CAD-DATABASE-IN-COMPLEX-INDUSTRIAL-ENVIRONMENTS.pdf`.
Relevance: **medium**.

- Replaces the equipment in a laser scan of an electricity substation by models from a catalogue.
- **Input:** a terrestrial laser scan and three CAD models; the objects are about 1 x 1 x 5 m.
- **Mechanism:** grows regions that stop at edges, removes the ground and the cables, and takes what stands apart as one object; compares each object with every model, using descriptions at two sizes (0.3 and 2 m); keeps the model with the largest overlap, if that is at least 40%.
- Gives all 81 objects the right model, at most 12 cm and 4 degrees off, but places 7% the wrong way round.
- Objects that are almost symmetric can only be turned the right way by the one detail that breaks the symmetry; with evenly spread points instead of striking ones, 39% end up the wrong way round.
- For a gabled roof, dormers and chimneys would have to play this part (my inference).
- Describing every point at a small and a large size at once is simple and beats the well-known descriptions (SHOT: 96% recognised and 10% the wrong way round).
- **Limits:** only three models; the objects stand metres apart, whereas terraced dwellings touch (last part my inference).

### Yoshiuchi 2019

*Detection of steel materials and bolts from point-clouds of power transmission pylon* ([link](https://doi.org/10.14733/cadaps.2020.575-584)).
PDF: `Yoshiuchi2019_Detection-of-Steel-Materials-and-Bolts-from-Point-Clouds-of-Power-Transmission-Pylon.pdf`.
Relevance: **low**.

- Finds the steel members and bolts of a power pylon in a laser scan from the ground.
- **Mechanism:** finds planes, merges and then splits them along their centre lines, and grows them again with a limit that follows from the local fit; a bolt is a small plane just above a large one, to which a hexagon of a standard size is fitted.
- Finds 202 of 206 bolts; in a test at 5 m their centres are 0.3 mm off, against 1.1 mm for a simpler method.
- Only the side of a bolt that faces the scanner is measured, so the middle of its points is not its centre; fitting the whole known shape solves this.
- The same holds for a roof of which one side is measured better than the other (my inference).
- Treats every bolt on its own and does not use their regular spacing.
- **Limits:** needs very dense scans; thin plates that are bolted on are missed.

Not read, because I could not download a free PDF: [Liu 2025](https://doi.org/10.1109/icra55743.2025.11128131), [Bosché 2010](https://doi.org/10.1016/j.aei.2009.08.006), [Pang 2015](https://doi.org/10.2118/174069-ms), [Sharif 2017](https://doi.org/10.1111/mice.12306), [Xie 2020](https://doi.org/10.1016/j.cad.2019.102805), [Saydam 2021](https://doi.org/10.1109/access.2021.3120207), [Guo 2024](https://doi.org/10.1088/1361-6501/ad6e0d).

## Instancing in CAD, BIM and meshes

### Shikhare 2001

*Compression of large 3D engineering models using automatic discovery of repeating geometric features*.
PDF: `Shikhare2001_Compression-of-large-3D-engineering-models-using-automatic-discovery-of-repeating-geometric.pdf`.
Relevance: **low**.

- One of the first methods to find repeated parts in a 3D model by itself, to make files smaller.
- **Input:** triangle meshes of buildings and machines, in which every copy is stored in full.
- **Mechanism:** splits the model into connected pieces, turns each piece to a standard position with its main axes, and compares sizes and corner points; copies are stored once, with a transformation for each place.
- Then does the same for details inside the pieces, by growing outwards from corners that look alike.
- Pieces that share the same transformation are joined into a larger repeated unit; windows, doors and dormers could be joined into a dwelling in the same way (last part my inference).
- In a model of the Capitol, 2,569 of the 2,662 pieces were copies of 93 others; files became 80 to 93% smaller.
- **Limits:** needs copies with the same corner points, so it does not work on scans; main axes are unclear for symmetric pieces.

### Chiang 2016

*Identification of regularities in CAD part and assembly models* ([link](https://doi.org/10.1007/978-3-319-33111-9_33)).
PDF: `Chiang2016_Identification-of-Regularities-in-CAD-Part-and-Assembly-Models.pdf`.
Relevance: **low**.

- Finds rows, circles and mirrored pairs of equal parts in a CAD model, so that the pattern can be edited as a whole.
- **Input:** a CAD model and the list of repeated parts; it does not find the parts itself.
- **Mechanism:** replaces every part by its centre, links centres at equal distances, follows chains of at least three centres along a line or circle, and only then checks whether the parts also point the same way.
- The result is a small set of numbers (start, step, count), which is what a parametric model of a terrace needs too (last part my inference).
- Takes the longest chain first, which can leave other parts without a pattern; the authors mention looking for the set of patterns that covers everything as a next step.
- **Limits:** exact models only, and parts must sit on the same surface; shown on a few examples without scores.

### Vonthron 2018

*Removing duplicated geometries in IFC models using rigid body transformation estimation and flyweight design pattern* ([link](https://doi.org/10.1186/s40327-018-0061-x)).
PDF: `Vonthron2018_Removing-duplicated-geometries-in-IFC-models-using-rigid-body-transformation-estimation-and.pdf`.
Relevance: **medium**.

- Finds elements in a building model (IFC) that have the same shape but are stored separately, and replaces them by one shared shape; the closest match here to storing repeated dwellings in CityJSON.
- **Input:** an IFC model in which all coordinates are already in world coordinates.
- **Mechanism:** compares only elements of the same type, checks that their geometry is built up the same way, computes the best rotation and shift with a closed formula, and checks every point.
- A tunnel of 530 equal rings of eight segments went from 123 MB to between 3.5 and 5.0 MB; two existing programs could not shrink it, because they only compare the text of the file.
- Explains the weak side of sharing: when one copy changes, all change, so software has to make a separate copy at that moment or keep track of who uses what.
- The same holds for CityJSON templates: an extension on one dwelling means that this dwelling needs its own geometry (my inference).
- **Limits:** copies must have the same number and order of points, so measured buildings would have to be made exactly equal first (last part my inference).

### Figueiredo 2023

*Unsupervised method for identifying shape instances on 3D CAD models* ([link](https://doi.org/10.1016/j.cag.2023.08.018)).
PDF: `Figueiredo2023_Deep-Learning-Based-Shape-Matching-Framework-on-3D-CAD-Models_2022-PhD-thesis.pdf`.
Relevance: **medium**.
Version: the PDF is the author's 2022 PhD thesis.

- Finds repeated parts in large CAD models, also when the copies were modelled with different triangles.
- **Input:** triangle meshes that are already split into parts; the method samples points on each part and works with those.
- **Mechanism:** brings every part to a standard position and size, lets a network that has learned to reproduce the points give each part a short description, groups the descriptions, and fits one reference part to all members of its group.
- A copy is accepted only after three checks: distances measured in both directions, the largest distance, and the surface area; otherwise the part keeps its own geometry.
- Measuring distance in one direction only had let a wall without a doorway replace one with a doorway; a dormer on a roof can get lost in the same way (last part my inference).
- Too many groups worked better than too few.
- Memory use fell by 77.6% on average over five models, against 72.0% for an older method that compares the triangles; that older method was still better on the two models made mostly of simple shapes.
- **Limits:** the parts must be separate from the start; scanned point clouds are only mentioned as future work.

### Sun 2026

*Affine-covariant mesh instancing for lightweight large-scale 3D scenes* ([link](https://doi.org/10.3390/geomatics6030051)).
PDF: `Sun2026_AffineCovariant-Mesh-Instancing-for-Lightweight-Large-Scale-3D-Scenes.pdf`.
Relevance: **medium**.

- Finds meshes that are equal after moving, turning and stretching, and stores them once; from a geomatics journal.
- **Input:** closed solids; point clouds, open surfaces and noisy meshes are outside its scope.
- **Mechanism:** moves each solid to its centre of mass, turns it to its main axes, scales it to the same spread in all three directions, and compares a few numbers: box size, how much of the box is filled, and surface area.
- A bridge went from 1,598 separate meshes to 168, while a tool that only finds exact copies reached 844.
- With building models that are already closed solids, such as LOD2 models, a few of these numbers would give a cheap first grouping of dwellings (my inference).
- Stretching hides differences: rails of different length were wrongly merged; in the same way, gabled houses of different sizes could become equal (last part my inference).
- **Limits:** tolerances of 0.1% suit exact models; models made from scans would need much looser ones (last part my inference).

Not read, because I could not download a free PDF: [Cai 2009](https://doi.org/10.1145/1670252.1670283), [Wen 2013](https://doi.org/10.1155/2013/607086), [Ivson 2014](https://doi.org/10.1109/sibgrapi.2014.34).

## Exemplar, few-shot and unsupervised learning

### Oude Elberink 2014

*User-assisted object detection by segment based similarity measures in mobile laser scanner data* ([link](https://doi.org/10.5194/isprsarchives-xl-3-239-2014)).
PDF: `OudeElberink2014_User-assisted-Object-Detection-by-Segment-Based-Similarity-Measures-in-Mobile-Laser-Scanner.pdf`.
Relevance: **high**.

- **Input:** mobile laser scan of 800 m of road in Enschede, 20 million points, 337 objects in 13 classes.
- **Mechanism:** the user picks one or a few example objects; every other segment is compared with them by a height histogram (30 bins of 50 cm) and the size and proportions of its bounding box, using a plain correlation; ICP then checks the match point by point.
- With four examples per class: 124 of 130 cars found with 22 false alarms, 22 of 22 lamp posts with 8 false alarms, 41 of 42 trees with 10 false alarms.
- The authors propose using the ICP result to find attachments, such as a traffic sign added to a lamp post: the same idea would show an extension on a repeated house (second half my inference).
- An example taken from the same scan already carries the scanner set-up and point density, which is the main argument for working with examples.
- Errors came mostly from segmentation: what touches becomes one segment, the normal situation in a terrace (second half my inference).

### Sunkel 2013

*A correlated parts model for object detection in large 3D scans* ([link](https://doi.org/10.1111/cgf.12040)).
PDF: `Sunkel2013_A-Correlated-Parts-Model-for-Object-Detection-in-Large-3D-Scans.pdf`.
Relevance: **medium**.

- **Input:** street-level scans of Hannover, 126 million points.
- **Mechanism:** the user marks corresponding points on a few examples; the method learns which local shapes belong together, where they sit relative to each other and how much both may vary (a covariance matrix), and then finds all other instances; found instances can serve as parts of a larger pattern, such as a grid of windows.
- From 35 marked windows it found a large share of the windows in the rest of the city in under two minutes, with few false alarms according to the figure; no overall percentage is given.
- Keeping all correlations between parts worked better than looser models, mostly for varied types.
- Learning what may vary between copies is a second way, next to Kim 2012, to keep variation in the model (my comparison).
- **Limits:** needs corners and edges to be visible, so dense facade scans; looks only at points of high curvature in the city-wide run (first half my inference).

### You 2022

*One-shot general object localization* ([link](https://doi.org/10.48550/arXiv.2211.13392)).
PDF: `You2022_One-Shot-General-Object-Localization.pdf`.
Relevance: **low**.

- OneLoc: finds an object in photos after seeing it in one short video.
- **Mechanism:** every sampled point in the photo predicts in which direction the centre of the object lies, pairs of points vote for a centre, and the place with most votes wins.
- Spreading the voting points evenly over the photo, instead of only at striking spots, raised the share of objects found from 42% to 90% on objects with little texture (counted as found when the box overlaps the true one by at least 25%).
- In airborne data the point density also varies, so votes should be evened out or the dense strips win (my inference).
- Voting for a corner of the object instead of its centre failed (19% against 88%).
- Several copies in one photo were only tested on three short videos.
- **Limits:** photos only; needs 15 minutes of training per object.

### Wang 2018a

*SGPN: similarity group proposal network for 3D point cloud instance segmentation* ([link](https://doi.org/10.1109/cvpr.2018.00272)).
PDF: `Wang2018a_SGPN-Similarity-Group-Proposal-Network-for-3D-Point-Cloud-Instance-Segmentation.pdf`.
Relevance: **low**.

- SGPN: the first network that divides a point cloud directly into separate objects.
- **Mechanism:** gives every point a description, trained so that points of the same object are close together, and reads the objects from a table that compares all pairs of points.
- Simply taking connected points with the same label scored 20% on indoor scans, against 54% for this method, because that merges objects of one kind that stand close together.
- In a terrace the same would happen: all points labelled as roof are connected, so the row becomes one object (my inference).
- **Limits:** needs labelled training data; the table grows with the square of the number of points, so scenes of 100,000 points or more are out of reach.

### Yang 2019

*Learning object bounding boxes for 3D instance segmentation on point clouds* ([link](https://doi.org/10.48550/arXiv.1906.01140)).
PDF: `Yang2019_Learning-Object-Bounding-Boxes-for-3D-Instance-Segmentation-on-Point-Clouds.pdf`.
Relevance: **low**.

- 3D-BoNet: divides an indoor point cloud into objects by first predicting a box for each object and then deciding for every point in the box whether it belongs.
- Drawing a rough box is easier to learn than finding the exact edge, and without training on boxes precision fell from 58% to 37%.
- A building footprint is such a box, and it comes for free (my inference).
- Boxes are compared by the points they share as well as by their corners, because the points are spread unevenly.
- Scored 48.8% on the ScanNet test of indoor scans.
- **Limits:** needs labelled training data; boxes stand parallel to the axes, with a fixed maximum number per block of one by one metre.

### Qi 2019

*Deep Hough voting for 3D object detection in point clouds* ([link](https://doi.org/10.1109/iccv.2019.00937)).
PDF: `Qi2019_Deep-Hough-Voting-for-3D-Object-Detection-in-Point-Clouds.pdf`.
Relevance: **low**.

- VoteNet: finds objects in indoor scans by a learned form of voting.
- **Mechanism:** every sampled point predicts where the centre of its object is; the predictions pile up near the centre, and each pile gives one object with a box and a type.
- Voting added about 5 points to the score on one data set and 13 on another, most for objects whose surface lies far from their centre.
- Seen from the air a house is such an object, because the points lie on the roof only (my inference).
- Uses no colour and still beat methods that do.
- Missed doors, windows and pictures; the authors call finding those without colour almost impossible.
- **Limits:** needs thousands of labelled scenes; indoor only.

### Jiang 2020

*PointGroup: dual-set point grouping for 3D instance segmentation* ([link](https://doi.org/10.1109/cvpr42600.2020.00492)).
PDF: `Jiang2020_PointGroup-Dual-Set-Point-Grouping-for-3D-Instance-Segmentation.pdf`.
Relevance: **low**.

- PointGroup: divides indoor point clouds into objects, also when objects of the same kind touch.
- **Mechanism:** every point predicts its kind and the shift to the centre of its object; points are grouped twice, at their real position and after the shift, and a small network picks the best groups.
- Grouping at the real position merges neighbours of the same kind, such as pictures side by side on a wall; grouping after the shift makes mistakes at the edges of large objects; together they work best.
- The grouping distance is sensitive: too small breaks objects where the points are sparse, too large merges neighbours.
- Could divide a terrace into dwellings, with cadastral footprints as training labels (my inference), but where footprints exist they already give that division.
- Scored 63.6% on the ScanNet test, against 48.8% for Yang 2019 and 14.3% for Wang 2018a.
- **Limits:** needs labelled training data; tested indoors with points every few centimetres.

### Schult 2023

*Mask3D: mask transformer for 3D semantic instance segmentation* ([link](https://doi.org/10.1109/icra48891.2023.10160590)).
PDF: `Schult2023_Mask3D-Mask-Transformer-for-3D-Semantic-Instance-Segmentation.pdf`.
Relevance: **medium**.

- Mask3D: divides a whole point cloud into objects in one step, without voting for centres or grouping by distance.
- **Input:** coloured point clouds of rooms, and an artificial data set that imitates aerial photogrammetry of cities (25 scenes, 6 km²).
- **Mechanism:** starts from 100 candidate objects spread over the scene; each candidate repeatedly looks at the points and claims the ones that fit, until every object has its own candidate.
- Scored 78% on the ScanNet test, against 64% for Jiang 2020 and 14% for Wang 2018a, and 74% on the artificial city data, against 39% for Jiang 2020.
- Its systematic mistake is joining two objects that look alike but lie far apart, such as two windows, because their points get nearly the same description; splitting the result by distance repairs part of it.
- For repeated dwellings this works both ways: copies would be mixed up in the same manner, but the same nearly equal descriptions could be used to find them (my inference).
- **Limits:** needs labelled training data and about 78 hours of training.

### Zhao 2021

*Few-shot 3D point cloud semantic segmentation* ([link](https://doi.org/10.1109/cvpr46437.2021.00876)).
PDF: `Zhao2021_Few-shot-3D-Point-Cloud-Semantic-Segmentation.pdf`.
Relevance: **low**.

- Labels the points of a new kind of object after seeing one or five labelled examples of it.
- **Input:** indoor scans in blocks of 1 by 1 m with 2,048 points; many labelled examples of other kinds for training.
- **Mechanism:** describes every kind by several typical descriptions instead of one average, and lets labels spread from these to similar points and from point to point.
- With one example it labels 55% (S3DIS) and 42% (ScanNet) of two new kinds correctly, measured as overlap; with five examples 64% and 52%.
- Adapting an ordinary network to the examples gives only 38% and 30% with one example.
- Several typical descriptions suit a dwelling type with variants better than one average dwelling (my inference).
- **Limits:** says what kind a point belongs to, not which object, so it does not separate copies.

### Ngo 2022

*Geodesic-Former: a geodesic-guided few-shot 3D point cloud instance segmenter* ([link](https://doi.org/10.1007/978-3-031-19818-2_32)).
PDF: `Ngo2022_Geodesic-Former-A-Geodesic-Guided-Few-Shot-3D-Point-Cloud-Instance-Segmenter.pdf`.
Relevance: **low**.

- Geodesic-Former: finds all objects of a new kind in a room after seeing one or five examples.
- **Mechanism:** compares the example with the points of the scene, and measures distance along the surface instead of in a straight line, because points that are close but not connected belong to different objects.
- Finds 20% with one example and 25% with five (average precision at half overlap), against 12% for the best of three ordinary methods adapted to the task.
- So a learned search with only a few examples is still far from reliable, also indoors with dense data (my reading).
- Distance along the surface does not separate dwellings under one continuous roof (my inference).
- **Limits:** needs full labels of other kinds for training; more than five examples hardly help.

### Zhao 2022

*Prototypical VoteNet for few-shot 3D point cloud object detection* ([link](https://doi.org/10.48550/arXiv.2210.05593)).
PDF: `Zhao2022_Prototypical-VoteNet-for-few-shot-3D-point-cloud-object-detection.pdf`.
Relevance: **low**.

- Adapts VoteNet (Qi 2019) so that it finds a new kind of object after one to five examples.
- **Mechanism:** keeps a memory of 120 basic shapes, such as plates and corners, that all kinds share, and adds the average description of the examples of each kind.
- With one, three and five examples it reaches 15%, 31% and 32% on indoor scans (average precision at a quarter overlap).
- Adjusting only the last layers of a trained network, which works for photos, fails here: 0.5% with one example, because no large collection of 3D data exists to train on first.
- Basic shapes shared by all types are close to the roof planes, ridges and corners that all dwellings share (my inference).
- **Limits:** boxes only; indoor scans; low accuracy.

### Takmaz 2023

*OpenMask3D: open-vocabulary 3D instance segmentation* ([link](https://doi.org/10.48550/arXiv.2306.13631)).
PDF: `Takmaz2023_OpenMask3D-Open-Vocabulary-3D-Instance-Segmentation.pdf`.
Relevance: **low**.

- OpenMask3D: finds objects in a room scan from a description in words, or from a picture.
- **Input:** a point cloud plus photos with known position and depth.
- **Mechanism:** cuts out all objects with Mask3D (Schult 2023) while ignoring their type, picks the five photos that show each object best, and describes the object with a network trained on pictures with captions.
- Finds 20% of 200 kinds of objects without any training on them, against 36% for a network trained on them (average precision at half overlap).
- With perfectly cut-out objects it beats the trained network on rare kinds (33% against 22%), so cutting out is the weak step, not recognising.
- Footprints already cut out the dwellings, and aerial photos could take the place of the indoor photos (my inference).
- **Limits:** needs photos; takes 5 to 10 minutes per room; has no view of how objects lie in relation to each other.

### Rozenberszki 2024

*UnScene3D: unsupervised 3D instance segmentation for indoor scenes* ([link](https://doi.org/10.1109/cvpr52733.2024.01886)).
PDF: `Rozenberszki2024_UnScene3D-Unsupervised-3D-Instance-Segmentation-for-Indoor-Scenes.pdf`.
Relevance: **low**.

- UnScene3D: learns to divide rooms into objects without any labels.
- **Mechanism:** cuts the surface into small smooth pieces, groups pieces with similar learned descriptions into a few rough objects, and trains a network in four rounds on these and on its own most certain results.
- Finds 32% with photos and geometry and 26% with geometry only, against 13% for the best simple grouping method (average precision at half overlap).
- Starting from a few reliable examples works better than from many doubtful ones, because errors pass through all later rounds.
- Groups have to be limited to connected pieces, because otherwise one group covers several objects that look alike.
- For dwellings the same order makes sense: start from the copies that fit best and extend from there (my inference).
- **Limits:** needs a mesh; small objects are missed; tested indoors only.

### Huang 2024

*Segment3D: learning fine-grained class-agnostic 3D segmentation without manual labels* ([link](https://doi.org/10.1007/978-3-031-72754-2_16)).
PDF: `Huang2024_Segment3D-Learning-Fine-Grained-Class-Agnostic-3D-Segmentation-Without-Manual-Labels.pdf`.
Relevance: **low**.

- Segment3D: trains a network for dividing point clouds into objects with labels that an image network made automatically.
- **Mechanism:** divides photos into objects with an existing network (SAM), transfers the result to the points, trains on that, and trains again on its own most certain results for whole rooms.
- Beats the same kind of network trained on labels made by hand (23 against 17%, average precision at half overlap), mostly on small objects (16 against 5%).
- Applied to street scans without new training, both do badly: 4% and 2%.
- So a network trained indoors cannot simply be used on outdoor scans, let alone airborne ones (last part my inference).
- **Limits:** needs photos with depth for training; finds objects, not which of them are copies.

### Zhang 2024b

*FreePoint: unsupervised point cloud instance segmentation* ([link](https://doi.org/10.1109/cvpr52733.2024.02669)).
PDF: `Zhang2024b_FreePoint-Unsupervised-Point-Cloud-Instance-Segmentation.pdf`.
Relevance: **low**.

- FreePoint: divides room scans into objects without labels and without photos.
- **Mechanism:** removes the large planes (floor, walls, ceiling), links neighbouring points by position, colour and learned description, cuts the links into groups, and trains a network on the result.
- Finds 39%, against 32% for Rozenberszki 2024 on the same rooms (average precision at half overlap).
- The grouping contains chance; combining ten runs raised the final result from 25 to 36%, a cheap trick for any method with random steps, such as finding roof planes (last part my inference).
- Methods that divide a scene from the top down mix up objects of the same kind even when they are far apart, and scans usually hold many similar objects.
- **Limits:** removing large planes as background would remove the roofs themselves (my inference); needs coloured, dense scans.

### Zhang 2026

*FoundObj: self-supervised foundation models as rewards for label-free 3D object segmentation* ([link](https://doi.org/10.48550/arXiv.2605.27178)).
PDF: `Zhang2026_FoundObj-Self-supervised-Foundation-Models-as-Rewards-for-Label-free-3D-Object-Segmentation.pdf`.
Relevance: **low**.

- FoundObj: learns to find objects in rooms without labels, by growing a small piece of surface until it looks like a whole object.
- **Mechanism:** adds neighbouring pieces one at a time and checks the result in two ways: do all points agree on one centre (shape), and does the piece differ from its surroundings in descriptions taken from photos (appearance).
- Finds 46%, against 38% for Rozenberszki 2024; shape alone gives 37% and appearance alone 40% (average precision at half overlap).
- Descriptions from photos alone often fail to separate neighbouring objects of the same kind; the check on shape does that.
- Trained on one set of rooms and tested on another, it does as well as a network trained with labels (24 against 22%), so labels help less once the data change.
- Mistakes in the self-made labels carry over: with cleaned labels it would reach 60%.
- **Limits:** rooms only; needs photos for training.

### Jenkins 2023

*CountNet3D: a 3D computer vision approach to infer counts of occluded objects* ([link](https://doi.org/10.1109/wacv56688.2023.00302)).
PDF: `Jenkins2023_CountNet3D-A-3D-Computer-Vision-Approach-to-Infer-Counts-of-Occluded-Objects.pdf`.
Relevance: **low**.

- CountNet3D: estimates how many products stand on a shelf, including those hidden behind the front row.
- **Input:** photos and laser points from a phone.
- **Mechanism:** finds the front products in the photo, takes the points in a beam behind each of them, and lets a network give the number directly instead of finding every product.
- Wrong by 4% on artificial scenes, against 38% for the best method that finds each object in 3D and 13% for one that finds them in a view from above.
- On real scenes it is wrong by 11%.
- Using coordinates relative to the centre of each beam nearly halved the error, a reason to compare dwellings in their own coordinate system too (last part my inference).
- Assumes that everything behind a product is of the same kind.
- **Limits:** gives a number, not positions, so it does not help to build a model.

### Owusu 2026

*Object counting across modalities: taxonomies, benchmarks, applications, and open challenges* ([link](https://doi.org/10.48550/arXiv.2608.23845)).
PDF: `Owusu2026_Object-Counting-Across-Modalities-Taxonomies-Benchmarks-Applications-and-Open-Challenges.pdf`.
Relevance: **low**.

- Survey of object counting in images, video and 3D data from 2013 to 2026, based on a table of 620 papers.
- The branch closest to this thesis is counting by example: one to three marked examples are given, and the method finds everything similar, whatever the object is.
- Main warning: a correct count proves little, because missed objects and false ones can cancel out; its example counts ten apples correctly by missing three and adding three tomatoes.
- For this thesis that means scoring repetition detection per dwelling and by position, not by the number of dwellings found (my inference).
- Methods that work from an example suffer when the example is untypical, since the error carries over to every other match; a reason to build the example dwelling from several copies (last part my inference).
- The part on 3D data is short (section VII-B, four methods, for example on stacked goods and shop shelves) and has nothing on buildings; buildings appear only as a class to count in aerial images.
- Useful mainly for its argument about evaluation.

### Yeshwanth 2026

*Lookalike3D: seeing double in 3D* ([link](https://doi.org/10.48550/arXiv.2603.24713)).
PDF: `Yeshwanth2026_Lookalike3D-Seeing-Double-in-3D.pdf`.
Relevance: **medium**.

- **Input:** photos of objects in indoor scenes; a new data set with 76,000 pairs marked identical, similar or different.
- **Mechanism:** a network on top of a pretrained image model scores how alike two objects are and sorts the pair into one of the three classes; identical pairs are then chained into groups.
- Score (IoU) 0.65 for identical, 0.18 for similar and 0.65 for different pairs; with automatically segmented objects 0.50, 0.15 and 0.29.
- The near-identical class is by far the hardest, for this and for all compared methods; that is exactly the class of a house with an extension (second half my inference).
- Its definition of "similar" is useful: shape, moved parts, mirrored, deformed, or texture differs.
- **Limits:** relies on photos; arXiv preprint of 2026.

Not read, because I could not download a free PDF: [Chen 2019](https://doi.org/10.1680/icsic.64669.225).

## Reconstruction that exploits repeats

### Violante 2025

*Splat and replace: 3D reconstruction with repetitive elements* ([link](https://doi.org/10.1145/3721238.3730727)).
PDF: `Violante2025_Splat-and-Replace-3D-Reconstruction-with-Repetitive-Elements.pdf`.
Relevance: **medium**.

- **Input:** photos of a scene, turned into a 3D Gaussian splat; four synthetic and four real scenes, plus three from public sets; one is a house with two equal windows.
- **Mechanism:** the user clicks every copy once, each copy is cut out, aligned to the best-covered copy (by matching rendered pictures, then ICP), all copies are merged into one shared shape and optimised together.
- Every copy keeps a small individual correction on top of the shared shape, but only for colour; the geometry is taken to be identical.
- On real scenes the picture quality rose by 1.6 dB over the best other method, and by 2.7 dB on the repeated parts.
- Matching point descriptors (FPFH with RANSAC) failed on this noisy data with about 50 degrees of error against 0.5 degrees for their route.
- Gains most when the copies are seen from different sides; the authors name the number and variability of the copies as the natural limit.
- "Shared shape plus a small correction per copy" is the data model the thesis needs, extended from colour to geometry (my inference).
- **Limits:** works on images, copies must be pointed out by hand.

### Cheng 2023

*Structure from duplicates: neural inverse graphics from a pile of objects* ([link](https://doi.org/10.52202/075280-0752)).
PDF: `Cheng2023_Structure-from-Duplicates-Neural-Inverse-Graphics-from-a-Pile-of-Objects.pdf`.
Relevance: **medium**.

- **Input:** one photo of many identical objects (cans, bottles, hydrants).
- **Mechanism:** treats every copy as another view of one object, solves the relative poses with structure from motion and fits one shared shape and material.
- Accuracy improved from 6 to about 30 copies and then fell: with 60 copies pose errors reached 51 degrees.
- One photo of ten copies gave a better result than ten photos of one object in their test.
- **Limits:** copies must be nearly identical, masks must be accurate, about a day of computing; images only.

### Dobre 2026

*FurnSet: exploiting repeats for 3D scene reconstruction* ([link](https://doi.org/10.48550/arXiv.2604.20093)).
PDF: `Dobre2026_FurnSet-Exploiting-Repeats-for-3D-Scene-Reconstruction.pdf`.
Relevance: **low**.

- **Input:** one picture of a furnished room (synthetic data sets).
- **Mechanism:** a network learns a fingerprint per object, lets objects with similar fingerprints share information while their shapes are generated, and places one shape per group at every location.
- On repeated objects the shape error was 0.028 against 0.044 for the best other method; without the sharing step it was 0.049.
- **Limits:** indoor, synthetic, trained with known identities; arXiv preprint of 2026.

### Wu 2026

*JRM: joint reconstruction model for multiple objects without alignment* ([link](https://doi.org/10.48550/arXiv.2603.25985)).
PDF: `Wu2026_JRM-Joint-Reconstruction-Model-for-Multiple-Objects-without-Alignment.pdf`.
Relevance: **high**.

- **Input:** point clouds, pictures and text of indoor objects seen several times in a scene or in repeated scans.
- **Mechanism:** a generative network reconstructs all copies at once and lets them exchange information, without aligning them first; every copy keeps its own shape ("consistent, but not necessarily identical").
- Main finding for this topic: aligning and merging helps only if the alignment is right. With estimated alignment the error grew from 3.1 to 4.4 cm as scans were added, with perfect alignment it fell to about 2 cm.
- Merging with a similar but different object raised the error of align-and-merge from 3.3 to 4.8 cm, with a wrong object to 8.8 cm; the joint network stayed between 2.5 and 3.0 cm.
- So test whether two houses really are the same type before merging, and check the alignment (my inference).
- **Limits:** needs a large training set of 3D objects (400,000) and indoor-type input.

## Repeated patterns in images

### Leung 1996

*Detecting, localizing and grouping repeated scene elements from an image* ([link](https://doi.org/10.1007/bfb0015565)).
PDF: `Leung1996_Detecting-localizing-and-grouping-repeated-scene-elements-from-an-image.pdf`.
Relevance: **low**.

- One of the first methods that finds a repeated element in a single photo, such as the windows of a building.
- **Mechanism:** picks a striking patch, looks for similar patches next to it while allowing a small change of shape, enlarges the patch as long as the match improves, and then grows from neighbour to neighbour.
- Because every copy is only compared with its direct neighbour, gradual change is followed, such as windows that look smaller towards the far end of a street.
- The unit that it finds can be two real units, because two together repeat as well; in a terrace with mirrored pairs the same will happen (last part my inference).
- Describes the result as a graph: copies are the nodes, and every link holds the transformation between two neighbours.
- **Limits:** five example photos, no figures; a wrong step is not corrected later (Hays 2006).

### Schaffalitzky 1998

*Geometric grouping of repeated elements within images* ([link](https://doi.org/10.5244/c.12.2)).
PDF: `Schaffalitzky1998_Geometric-Grouping-of-Repeated-Elements-within-Images.pdf`.
Relevance: **low**.

- Finds repeats on a flat surface in a photo, by using the fact that a row or grid is described by very few numbers.
- **Mechanism:** a few matching lines or corners give a first guess of the step (4 numbers for a row, 6 for a grid); the other matches confirm or reject it; the step then shows where to look for copies that were missed.
- In its example it finds every copy in the grid that is not hidden.
- Averaging all copies gives a clean picture of the unit.
- Calls the problem a chicken and egg one: known units make the pattern easy to find, and a known pattern makes the units easy to find.
- Suggests two separate places for differences: in the unit itself and in its position; for dwellings these would be an extension and a shifted or stepped facade (last part my inference).
- **Limits:** flat surfaces and almost exact copies; a few example photos, no figures.

### Liu 2004

*A computational model for periodic pattern perception based on frieze and wallpaper groups* ([link](https://doi.org/10.1109/tpami.2004.1262332)).
PDF: `Liu2004_A-computational-model-for-periodic-pattern-perception-based-on-frieze-and-wallpaper-groups.pdf`.
Relevance: **medium**.

- Describes repeated patterns by their symmetry: every pattern that repeats in one direction belongs to one of 7 types, and every pattern in two directions to one of 17.
- **Mechanism:** compares a photo with a shifted copy of itself, finds the smallest step from the peaks, cuts out the units, takes the median of all units, and tests which turns and mirrorings leave the pattern unchanged.
- The 7 types are a ready-made list for rows: equal dwellings that are only shifted are one type, mirrored pairs are another (my inference).
- A peak counts if no higher peak lies close to it, not if it is high in itself, because false peaks halfway between two copies can be higher than real ones near the edge.
- The step follows from the pattern, but where a unit begins does not; they put the middle of the unit on a point of symmetry.
- A type with fewer symmetries always fits better, so a type with more symmetries needs a bonus to get a fair chance; the same holds for "all dwellings equal" against "each dwelling different" (last part my inference).
- Brick walls go wrong, because the large plain bricks outweigh the thin joints that carry the pattern; large roof faces could outweigh dormers in the same way (last part my inference).
- **Limits:** one pattern that fills the photo, seen straight from the front; examples, hardly any figures.

### Hays 2006

*Discovering texture regularity as a higher-order correspondence problem* ([link](https://doi.org/10.1007/11744047_40)).
PDF: `Hays2006_Discovering-Texture-Regularity-as-a-Higher-Order-Correspondence-Problem.pdf`.
Relevance: **low**.

- Finds a distorted grid in a photo by choosing the neighbours of all units at the same time.
- **Mechanism:** proposes possible units, and gives each one a next unit in two directions so that neighbours look alike and all steps agree with each other; the photo is then straightened, and the found units vote for new ones in the next round.
- All copies look alike, so likeness cannot tell which one is the neighbour; only agreement on the step can.
- On about 60 patterns it finds 60% completely and 20 to 30% partly.
- Most failures come from weak descriptions of the units, not from the matching.
- For about half of the patterns the striking points do not follow the repetition at all, and randomly chosen patches work better.
- **Limits:** needs a pattern in two directions; rows of dwellings repeat in one (last part my inference).

### Park 2009

*Deformed lattice detection in real-world images using mean-shift belief propagation* ([link](https://doi.org/10.1109/tpami.2009.73)).
PDF: `Park2009_Deformed-Lattice-Detection-in-Real-World-Images-Using-Mean-Shift-Belief-Propagation.pdf`.
Relevance: **medium**.

- Finds a distorted grid in a photo, and is the usual reference for this task (last part my reading).
- **Mechanism:** groups striking points that look alike; takes a point and its two nearest lookalikes as a first guess of the steps and lets the other points vote; then grows the grid outwards, adjusting all positions together so that both the look and the steps fit, and straightens the photo after every round.
- Finds 66% of the units in 143 photos, against 36% for Hays 2006; on photos of buildings 76 against 15%.
- The first guess of the steps is right in 85% of 261 photos.
- Picks striking points block by block, because the strongest points of the whole photo all lie in a few places.
- Every unit is held in place by its neighbours, so one that is hidden or badly measured can still be placed.
- The same grid can be drawn in many ways, so the scoring accepts a shifted grid; for dwellings the party walls decide where a unit begins (last part my inference).
- **Limits:** needs a pattern in two directions, one per photo.

### Cho 2009

*Feature correspondence and deformable object matching via agglomerative correspondence clustering* ([link](https://doi.org/10.1109/iccv.2009.5459322)).
PDF: `Cho2009_Feature-correspondence-and-deformable-object-matching-via-agglomerative-correspondence.pdf`.
Relevance: **low**.

- Groups the matches between two photos into objects, without knowing how many objects there are.
- **Mechanism:** starts from the most certain matches and merges groups step by step when their matches agree in position; small groups that are left over are thrown away.
- Finds 84% of the objects that 253 pairs of photos have in common.
- Copes better with many wrong matches than a method that weighs all matches at once, because the wrong ones never get into a large group.
- Can also compare a photo with itself to find several copies in it.
- **Limits:** needs photos with enough texture.

### Wu 2010

*Detecting large repetitive structures with salient boundaries* ([link](https://doi.org/10.1007/978-3-642-15552-9_11)).
PDF: `Wu2010_Detecting-Large-Repetitive-Structures-with-Salient-Boundaries.pdf`.
Relevance: **medium**.

- Finds repeated units on facades in photos, also when they repeat in one direction only, and where each unit begins and ends.
- **Mechanism:** straightens the photo, matches points along the facade to find the step, and looks for mirror axes; the boundary between two units is placed on a mirror axis.
- A place supports a step only if it matches at that step and not at a half or a third of it; this removes plain surfaces, which match at any step, and fine patterns such as roof tiles.
- Plain roof faces match at any step too, so the same test would leave only the parts that really show the rhythm (my inference).
- Mirror axes lie in the middle of a unit and between two units, so they give the boundaries up to one choice out of two.
- On 723 photos of buildings in Zurich it finds all main repeats in 79% (70% with good boundaries), a part in 12% and nothing in 9%.
- **Limits:** flat facades in photos; the units must be roughly symmetric.

### Aiger 2012

*Repetition maximization based texture rectification* ([link](https://doi.org/10.1111/j.1467-8659.2012.03023.x)).
PDF: `Aiger2012_Repetition-Maximization-based-Texture-Rectification.pdf`.
Relevance: **low**.

- Removes the perspective from a photo by looking for the correction that makes as many elements as possible equally large.
- **Mechanism:** cuts the photo into regions, gives each region a length, and lets groups of three regions vote for the correction that makes their lengths equal; the place with most votes wins.
- It does not need to know beforehand which elements are copies of each other, and they do not have to lie in a grid.
- The idea can be turned round: equal things that come out unequal show an error in the data, so equal dwellings could reveal a shift between flight strips (last part my inference).
- Copies that are only shifted leave part of the distortion open; turned copies are needed to settle it.
- **Limits:** flat scenes in photos; mostly examples judged by eye.

### Torii 2013

*Visual place recognition with repetitive structures* ([link](https://doi.org/10.1109/cvpr.2013.119)).
PDF: `Torii2013_Visual-Place-Recognition-with-Repetitive-Structures.pdf`.
Relevance: **low**.

- Recognises places in photos, and shows that repeated elements such as windows help when they are counted in the right way.
- **Mechanism:** groups similar features that lie close together, without assuming a grid, and then records that a repeat is present instead of how often it occurs.
- Counting every copy goes wrong, because one facade with many windows then outvotes everything else.
- On 24,000 photos from Pittsburgh it does about 12% better than a method that only gives repeats less weight.
- For comparing blocks or streets the same holds: describe which parts occur, not how many, because the number depends on the length of the row (my inference).
- **Limits:** photos; says which place it is, not where each copy lies.

### Pritts 2014

*Detection, rectification and segmentation of coplanar repeated patterns* ([link](https://doi.org/10.1109/cvpr.2014.380)).
PDF: `Pritts2014_Rectification-and-Segmentation-of-Coplanar-Repeated-Patterns.pdf`.
Relevance: **low**.

- Finds repeated elements on a flat surface in a photo, uses them to remove the perspective, and marks the pattern pixel by pixel.
- **Mechanism:** groups features that look alike, removes the perspective by requiring that copies have the same area, collects the features that recur together into one unit, and finally adjusts everything at once by drawing the pattern back into the photo.
- Copies may lie anywhere, may be shifted, turned or mirrored, and may miss some of their features.
- Also calls it a chicken and egg problem: a known unit makes the correction easier, and a corrected photo makes the unit easier to find.
- Adjusting all copies together makes them more alike, by 35% on average in three photos, because the noise of single copies drops out.
- Fitting one dwelling model to all copies at once would be the same last step (my inference).
- **Limits:** flat surfaces in photos; examples, hardly any figures.

### Lettry 2017

*Repeated pattern detection using CNN activations* ([link](https://doi.org/10.1109/wacv.2017.13)).
PDF: `Lettry2017_Repeated-Pattern-Detection-Using-CNN-Activations.pdf`.
Relevance: **low**.

- Finds a grid of repeated elements in a photo with the inner layers of a network that was trained for something else.
- **Mechanism:** every filter of the network reacts at certain places; the steps between places with the same reaction are put to a vote, the step with most votes wins, and the filters that support it vote for the middle of every unit.
- On more than 150 photos it finds 94% of the units, against 52% with hand-made descriptions in the same method; of what it finds, 82% is right, against 93%.
- So better descriptions make the difference here as well, and the network needed no training on repeats (first part my reading).
- Which step is the right one stays open: in one example it finds a larger pattern that the authors had overlooked, in another a smaller one.
- **Limits:** straightened photos with a grid parallel to the edges.

### Lu 2019

*Class-agnostic counting* ([link](https://doi.org/10.1007/978-3-030-20893-6_42)).
PDF: `Lu2019_Class-Agnostic-Counting.pdf`.
Relevance: **low**.

- Counts objects of any kind in a photo after one example has been pointed out.
- **Mechanism:** a network learns from videos, in which the same object comes back in every image, whether two pieces of a photo show the same thing; it then makes a map of where the photo looks like the example, and the peaks are counted.
- Trained further on only 3 photos of car parks from above (99 cars), it is 13 cars off per photo, against 24 for the best earlier method with all 989 photos; with all photos it is 7.5 off.
- A good count can hide mistakes, because missed objects and false ones cancel out, so positions have to be checked as well.
- The same trick could give training data here: one dwelling in several flight strips or years is a repeat that nobody has to mark (my inference).
- **Limits:** photos; needs an example and some extra training for a new kind of image.

### Ranjan 2021

*Learning to count everything* ([link](https://doi.org/10.1109/cvpr46437.2021.00340)).
PDF: `Ranjan2021_Learning-To-Count-Everything.pdf`.
Relevance: **low**.

- Counts objects of any kind in a photo after up to three examples have been pointed out.
- **Mechanism:** compares the examples in three sizes with the whole photo, turns the likeness into a density map that adds up to the number, and adjusts itself to the examples in every photo.
- Comes with 6,135 photos of 147 kinds of objects, 56 per photo on average.
- On kinds that it has never seen it is 22 off on average, against 33 for the best method that first finds each object and then counts.
- One example is almost as good as three (27 against 24 off).
- Lu 2019 without extra training does worse here than always giving the average number (63 against 48 off).
- **Limits:** photos; gives a number and a rough map; parts of the background that look alike are counted too.

Not read, because I could not download a free PDF: [Cho 2010](https://doi.org/10.1109/cvpr.2010.5539777), [Agrawal 2012](https://doi.org/10.1145/2425333.2425379), [Cai 2012](https://doi.org/10.1109/cvpr.2012.6247738), [Rodriguez-Pardo 2019](https://doi.org/10.1016/j.cag.2019.06.010).

## Other fields

### Bepler 2019

*Positive-unlabeled convolutional neural networks for particle picking in cryo-electron micrographs* ([link](https://doi.org/10.1038/s41592-019-0575-8)).
PDF: `Bepler2019_Positive-unlabeled-convolutional-neural-networks-for-particle-picking-in-cryo-electron.pdf`.
Relevance: **low**.

- Finds thousands of copies of one protein in very noisy microscope images, to average them into one sharp 3D model.
- **Mechanism:** trains a network on about 1,000 marked copies and treats the rest as unknown instead of wrong, with the expected share of copies as a guide.
- This matters because the rest is full of copies that nobody has marked; counting those as wrong gives much worse results.
- Finds 1.7 to 3.7 times as many good copies as the sets that were picked by hand; the model gets sharper in two of three cases and stays the same in the third, where the limit of the data was reached.
- More copies make the model sharper until too many wrong ones come in, so the sharpness of the merged model itself shows where to stop.
- For dwellings: mark one street, treat the rest as unknown, and stop adding copies when the merged roof no longer gets sharper (my inference).
- **Limits:** images with many copies of one particle of known size.

### Moebel 2021

*Deep learning improves macromolecule identification in 3D cellular cryo-electron tomograms* ([link](https://doi.org/10.1038/s41592-021-01275-4)).
PDF: `Moebel2021_Deep-learning-improves-macromolecule-identification-in-3D-cellular-cryo-electron-tomograms.pdf`.
Relevance: **low**.
Version: the PDF is the preprint.

- Finds large molecules of several kinds in noisy 3D images of cells with a network, and compares this with trying one example everywhere.
- **Mechanism:** the network gives every small cube a label; cubes with the same label are then gathered into single molecules, for which only the size of the molecule has to be known.
- On real images it scores 0.86 against 0.50 for trying one example everywhere, without the sorting step that normally follows the latter; a fifth of the 6,834 training examples gives almost the same score.
- Trying one example reacts to everything with strong contrast and a similar size, such as membranes.
- Learning several kinds at once works better than one network per kind; a network that knows only one kind also picks up its look-alike.
- The smallest molecules are the hardest and need the most examples.
- What both the network and the experts found is almost certain; what only one of them found is worth checking, and this added 20% to the copies that the experts had.
- For dwellings: run two independent methods and look only at the places where they differ (my inference).
- **Limits:** images built of cubes, not points; needs many marked examples.

### Chaillet 2023

*Extensive angular sampling enables the sensitive localization of macromolecules in electron tomograms* ([link](https://doi.org/10.3390/ijms241713375)).
PDF: `Chaillet2023_Extensive-Angular-Sampling-Enables-the-Sensitive-Localization-of-Macromolecules-in-Electron.pdf`.
Relevance: **low**.

- Shows that simply trying one 3D model in every place and direction works very well, as long as the directions are tried in small enough steps.
- **Mechanism:** moves the model through a 3D image in thousands of directions, keeps the best agreement per place, and separates copies from noise by fitting two curves to the scores.
- With steps of 13 degrees it finds 91% of the copies and with 7 degrees 99%; the step that is needed follows from the size of the object and the smallest detail in the data.
- For a dwelling of 10 m and details of 0.3 m this would be steps of about 1.7 degrees (my arithmetic), which is affordable because a house stands upright and only one direction has to be tried (my inference).
- According to the authors, part of the advantage that other methods report may come from comparing with steps that are too coarse.
- The agreement also measures the quality of the data: it rises when the images are aligned better, even if the eye sees no difference, and falls at damaged edges.
- In the same way the agreement between equal dwellings could show how well flight strips are aligned (my inference).
- Leaving out 22% doubtful copies made the merged model slightly less sharp, so losing good copies costs more than keeping a few wrong ones.
- Drawing the nearest neighbours of all copies in one picture shows whether they form a chain; for terraces this would show the dwelling width as a peak (last part my inference).
- **Limits:** images built of cubes; one kind of object of known shape.

### Rice 2023

*TomoTwin: generalized 3D localization of macromolecules in cryo-electron tomograms with structural data mining* ([link](https://doi.org/10.1038/s41592-023-01878-z)).
PDF: `Rice2023_TomoTwin-generalized-3D-localization-of-macromolecules-in-cryo-electron-tomograms-with.pdf`.
Relevance: **medium**.

- Finds molecules in noisy 3D images of cells, also kinds that the network has never seen, from one example or even without an example.
- **Mechanism:** a network learns from simulated images to give pieces with the same molecule nearly the same description and pieces with another molecule a different one; afterwards one example is enough to find all others, or the user looks for dense groups in a picture of all descriptions.
- On seven kinds that it never saw it scores 0.82; trained on 20, 50 and 100 kinds it scores 0.49, 0.73 and 0.82, so the variety of the examples counts.
- Works on real images although it has only seen simulated ones: it finds 9 of 11 and 126 of 137 copies of two kinds, without false finds.
- Without an example it only works for kinds that occur often enough to form a group; seven copies were too few.
- This could be the recipe for dwellings: simulate scans of very many different dwelling types, learn a description in which equal types lie close together, and then look for dense groups (my inference).
- **Limits:** images built of cubes; misses small molecules and does not separate different states of the same one.

### Dormagen 2024

*Local classification of crystalline structures in complex plasmas using a PointNet* ([link](https://doi.org/10.1088/2632-2153/ad8062)).
PDF: `Dormagen2024_Local-classification-of-crystalline-structures-in-complex-plasmas-using-a-PointNet.pdf`.
Relevance: **low**.

- Decides for every particle in a cloud to which of three crystal patterns its surroundings belong.
- **Mechanism:** takes the space around a particle that is closer to it than to any neighbour, scatters 1,000 points over the surface of that cell, and gives them to a standard network for point clouds, trained on artificial crystals with noise.
- Makes 3% mistakes at 10% noise, against 11% for a method with hand-made descriptions.
- Particles in too much disorder are removed first, at 10% noise already 12 to 36% of them.
- Describes an element by how its neighbours lie around it instead of by its own shape; this could separate end dwellings from middle ones (last part my inference).
- **Limits:** the figures are for artificial data; the patterns must be known beforehand.

### Widdowson 2026

*Pointwise distance distributions for detecting near-duplicates in large materials databases* ([link](https://doi.org/10.1137/25m1736657)).
PDF: `Widdowson2026_Pointwise-Distance-Distributions-for-Detecting-Near-Duplicates-in-Large-Materials-Databases.pdf`.
Relevance: **low**.

- Decides quickly whether two crystals are the same, also when the positions of the atoms contain noise.
- **Mechanism:** writes down for every atom the distances to its 100 nearest neighbours, and compares the collections of these lists; position, direction, mirroring and the order of the atoms do not matter.
- A small shift of the atoms changes this description only a little, which is proved; comparing the smallest repeating unit does not have this property, because a tiny shift can double the unit.
- Two rows of dwellings could in the same way be compared without first choosing where a dwelling begins (my inference).
- Compares 1.8 million crystals with each other in about two hours on a normal computer, first roughly with averages and then exactly for the closest pairs, and finds that about a third of one database consists of near-copies.
- **Limits:** needs the same points in both copies, such as atoms; laser points fall in random places, so corners or roof planes would have to be found first (last part my inference).

### Gené-Mola 2020

*Fruit detection and 3D location using instance segmentation neural networks and structure-from-motion photogrammetry* ([link](https://doi.org/10.1016/j.compag.2019.105165)).
PDF: `Gené-Mola2020_Fruit-detection-and-3D-location-using-instance-segmentation-neural-networks-and-structure-from.pdf`.
Relevance: **low**.

- Finds and counts apples on trees by marking them in photos and joining the photos into one 3D point cloud.
- **Mechanism:** a network trained on 12 photos (1,749 apples) marks the apples in 582 others; photogrammetry turns only the marked parts into points; marks from different photos that overlap by more than half become one apple; a simple check on number of points, volume, density and roundness removes false ones.
- In the point cloud 86% of what it finds is right and 91% of the apples are found, against 76 and 88% in single photos.
- The gain comes from seeing every apple several times: a mistake in one photo is rarely repeated in a second one.
- For dwellings: a find that shows up in two independent data sets, such as two flight years, is far more certain (my inference).
- What goes wrong is again touching copies (8.5% of the apples are joined with another) and copies seen from two sides that are counted twice (10.6%).
- **Limits:** hundreds of photos from 3 m away; one kind of round object.

Not read, because I could not download a free PDF: [Frangakis 2002](https://doi.org/10.1073/pnas.172520299), [Kirsh 2015](https://doi.org/10.1134/s1054661815030116), [Li 2012](https://doi.org/10.14358/pers.78.1.75).

## Surveys outside `docs/literature.md`

### Musialski 2013

*A survey of urban reconstruction* ([link](https://doi.org/10.1111/cgf.12077)).
PDF: `Musialski2013_A-Survey-of-Urban-Reconstruction.pdf`.
Relevance: **medium**.

- Survey of urban reconstruction from photographs and laser scans, up to 2013, written to connect computer graphics, computer vision and photogrammetry; not in `docs/literature.md`.
- Orders the field by what comes out: point clouds and cameras, single buildings with semantics, façades, and whole blocks or cities.
- Section 4.2 is the useful part here: it lists the work on symmetry and repetition in façades, from photographs and from ground-based scans, and places it between plain window detection and façade grammars.
- In the sections on airborne data and on whole cities there is no method that uses repetition between buildings; repetition appears only inside a façade, or in detailed models of a single building (my assessment of the survey, not its claim).
- Ties data to level of detail: airborne data for coarse models, ground-based data for single buildings, and façade detail (LOD3) for close range.
- Section 3.3 covers inverse procedural modelling, finding the rules and parameters that rebuild a given building, and says that most methods assume the rules are known and only fit the values.
- Concludes that fully automatic methods rest on assumptions that do not hold in practice, so their quality is too low for most uses, and that user input works better inside the pipeline than as a clean-up afterwards.
- Names symmetry detection and inverse procedural modelling as areas with room for contributions.
- Leads to check from it: Böhm 2008 (completing terrestrial scans by repetition), Nan et al. 2010 (SmartBoxes), Zhou and Neumann 2012 (global regularities in airborne building models).

### Mitra 2013b

*Structure-aware shape processing* ([link](https://www.staff.uni-mainz.de/wandm/papers/StructureAwareShapeProcessing_eg13.pdf)).
PDF: `Mitra2013b_Structure-Aware-Shape-Processing.pdf`.
Relevance: **high**.

- Survey of methods that work on the structure of a shape (parts, the parameters of each part, and the relations between parts) rather than on its surface; partly the same authors as the symmetry survey of 2013, and not in `docs/literature.md`.
- Gives a usable definition of a parametric model: parts, parameters and relations, where each of the three can be set by the user, fitted to a fixed model, or learned from data.
- Separates two kinds of repetition: the weak form, where copies of a part can be swapped for one another wherever they stand, and the strong form, where the placement itself follows a regular pattern.
- A housing estate has the weak form, and a single terrace may also have the strong one, so methods that only look for regular patterns will miss copies between rows (my inference).
- Names the circular problem behind all this work: good parts depend on the relations, and relations can only be found once the parts are known; the ways out are training data, user input or extra information. Footprints are such extra information (last part my inference).
- Argues that the parts of a shape are found more reliably from a set of related shapes than from one.
- The algebraic model of Bokeloh et al. 2012 stores each repeated pattern with a few numbers such as the count of copies, and keeps neighbouring patterns consistent when one changes; a possible pattern for a parametric terrace (last part my inference).
- Open problems listed in 2013: contradictory relations extracted from noisy scans, hierarchies that stay consistent between related shapes, and tests on more than small data sets.
- Mostly about clean models of furniture, vehicles and façades; scans get only the short section 5.3.

## Papers outside `docs/literature.md`

### Wichmann & Kada 2016

*Joint simultaneous reconstruction of regularized building superstructures from low-density LiDAR data using ICP* ([link](https://doi.org/10.5194/isprs-annals-iii-3-371-2016)).
PDF: `Wichmann2016_Joint-simultaneous-reconstruction-of-regularized-building-superstructures.pdf`.
Relevance: **high**.

- **Input:** airborne laser scans of 1.5 to 6 points/m²: artificial data and houses in Vaihingen.
- **Mechanism:** finds places where points lie above a roof plane, groups them by size, lays them on top of each other with ICP, splits a group where the fit is poor, builds one model from the merged points and puts it back in every place.
- The closest match to the central idea of the thesis: copies in an airborne scan are merged into a denser cloud, and the gaps of one copy are filled by the others.
- According to the authors, dormers can be modelled from about 1.5 points/m² if a building has many of the same kind.
- ICP may only shift, not turn, because the roof plane already gives the direction: 0 degrees on the same side of the roof, 180 degrees on the other side.
- The same could work for whole dwellings in a row, with the direction taken from the footprint (my inference).
- The first author's PhD thesis (2018, `Wichmann2018_Grammar-guided-reconstruction-of-semantic-3D-building-models_PhD-thesis.pdf`; I read section 6.2, pp. 181-182 and the conclusions) describes the method again; in Vaihingen it found two chimneys that are missing in the reference data, because the same roof has six more of them, and it missed chimneys where a building has only one or too few of them (pp. 181-182).
- The thesis calls it a major limitation that several copies must stand on the same roof (p. 210); merging over a whole row of dwellings would remove that limit (last part my inference).
- **Limits:** only dormers that stand on one roof plane, and only copies on the same building; the results are judged by eye, without accuracy figures or a count of what was missed.

### Ceylan 2017

*Discovering structured variations via template matching* ([link](https://doi.org/10.1111/cgf.12788)).
PDF: `Ceylan2017_Discovering-Structured-Variations-Via-Template-Matching.pdf`.
Relevance: **high**.

- Separates exact copies from variations that share only some of their dimensions, for example windows of the same width but another height.
- **Input:** photogrammetric point clouds of facades and one indoor scan; the user marks the windows, or marks one and lets the program find the others.
- **Mechanism:** fits adjustable templates (60 window models) to all windows at once; dimensions that come out nearly equal for several windows are then forced to be equal, and the fitting is repeated until nothing changes.
- For one set of 30 windows, fitting each window by itself chose five different templates; fitting them together gave five versions of one template, with one mistake.
- The clearest recipe found for a type with parameters: it shows which dimensions the copies share and which they do not (my assessment).
- Needs no regular spacing and also works across the different facades of one building.
- **Limits:** needs templates beforehand; cannot describe parts that only some copies have, such as a dormer that was added later; fails where about half of a window is hidden; comparing different buildings is left as future work.

### Xu 2015

*Detection and classification of changes in buildings from airborne laser scanning data* ([link](https://doi.org/10.3390/rs71215867)).
PDF: `Xu2015_Detection-and-Classification-of-Changes-in-Buildings-from-Airborne-Laser-Scanning-Data.pdf`.
Relevance: **medium**.

- From ITC in Enschede; finds what changed on buildings between two flights, in two parts of Rotterdam.
- **Input:** airborne scans of 2008, 2010 and 2012 with 30 to 40 points/m².
- **Mechanism:** measures the distance from every point to the nearest plane in the other flight, and calls a place changed, unchanged or unknown; unknown means that one of the flights has no points there; rules then name the change, for example a new dormer.
- Finds 92 and 83% of the changes in the two areas, but about half of what it reports does not matter, for example plants or parked cars.
- The places that differ stay the same when one of the flights is thinned from 40 to 1 point/m² (one example).
- If the roof is unchanged, the walls are assumed to be unchanged too, because walls have too few points to tell.
- The same comparison could be made between two dwellings of one row instead of two years, which would show extensions (my inference).
- **Limits:** ignores changes below 10 cm or 4 m²; small changes often get the wrong name.

### Meidow 2026

*Wide-area scene reconstruction with polyhedral buildings featuring recognized regularities* ([link](https://doi.org/10.5194/isprs-annals-xi-2-2026-313-2026)).
PDF: `Meidow2026_Wide-area-Scene-Reconstruction-with-Polyhedral-Buildings-featuring-Recognized-Regularities.pdf`.
Relevance: **medium**.

- Builds models with exact regularities from airborne scans: roof planes that are nearly parallel, equally steep or meeting in one point are made exactly so.
- **Input:** airborne scan of Ettlingen in Germany with about 20 points/m² per flight strip, about 7,600 buildings on 50 km².
- **Mechanism:** finds roof planes with RANSAC, estimates how uncertain each plane is, tests for neighbouring planes whether a rule such as "equal slope" or "horizontal ridge" could hold, and then adjusts all planes of a building together so that the accepted rules hold exactly.
- The only setting is the significance level of the test (5%), because the test takes the uncertainty of every plane into account.
- The same kind of test could decide whether two dwellings have the same ridge height or the same roof slope (my inference).
- Calls small roof structures such as dormers challenging, because only a few points are available and are used only locally, and calls generalising from them a major unsolved problem.
- **Limits:** rules are only looked for within one building; the result is compared with other models by eye only.

### Min 2022

*Hole filling of single building point cloud considering local similarity among floors* ([link](https://doi.org/10.3390/rs14081900)).
PDF: `Min2022_Hole-Filling-of-Single-Building-Point-Cloud-Considering-Local-Similarity-among-Floors.pdf`.
Relevance: **medium**.

- Fills holes in a facade with the points of another storey of the same building.
- **Input:** point clouds of three large buildings, made from drone photos.
- **Mechanism:** turns the building parallel to the axes, finds the edge of each hole, divides the height by the number of storeys, and copies the points that lie one or more storeys higher in the same place.
- Keeps windows and edges, where an ordinary smooth filling loses them.
- Measured on two holes that were cut out on purpose: error 0.20 against 0.25 for the larger one, and no real difference for the smaller one (0.065 against 0.066).
- The same would work along a row, with the dwelling width instead of the storey height (my inference).
- **Limits:** the number of storeys is given by hand; one copy fills the hole, so nothing is averaged or checked; large holes leave visible seams.

### Schack 2015

*Persistent scatterer aided facade lattice extraction in single airborne optical oblique images* ([link](https://doi.org/10.5194/isprsannals-ii-3-w4-197-2015)).
PDF: `Schack2015_Persistent-scatterer-aided-facade-lattice-extraction.pdf`.
Relevance: **low**.

- A freely available paper by the first author of Schack 2012 and 2014, which have no free PDF.
- **Input:** airborne oblique photos of Berlin with pixels of 15 cm, and strong reflection points from radar satellites.
- **Mechanism:** radar points at regular distances on a facade give the spacing; the photo is then searched at that spacing with one example window, which is averaged with every window found.
- Counted by hand how many facades are regular, meaning at least 3 by 3 equal elements without interruption: 32% in the city centre and 16% in mixed neighbourhoods.
- On one building complex it finds 60 to 70% of the windows, and 30 to 55% of what it finds is wrong.
- The spacing found in one kind of data guides the search in another; footprints could do the same for a scan (last part my inference).
- **Limits:** one spacing and one window size per facade; a small error in the spacing makes the windows drift away along the facade.

### Schack 2013

*Using lattice topology information to investigate persistent scatterers at facades in urban areas* ([link](https://doi.org/10.5194/isprsarchives-xl-1-w1-305-2013)).
PDF: `Schack2013_Using-lattice-topology-information-to-investigate-persistent-scatterers-at-facades.pdf`.
Relevance: **low**.

- An earlier, freely available paper by the first author of Schack 2012 and 2014, which have no free PDF.
- **Input:** strong reflection points from radar satellites and one oblique photo of large buildings in Berlin.
- **Mechanism:** joins points at equal steps into rows and rows into grids, and judges a grid by whether describing it takes less information than listing all its points; neighbours vote for places where a point is missing.
- The grid also improves the points: those in one column get the same position and those in one row the same height.
- The "less information" rule could decide whether a row of dwellings is a pattern (my inference).
- **Limits:** shown on a few large facades without accuracy figures; still needs a limit for when two predicted places are the same.

### Xue 2018

*Architectural symmetry detection from 3D urban point clouds: A derivative-free optimization (DFO) approach* ([link](https://doi.org/10.1007/978-3-030-00220-6_61)).
PDF: `Xue2018_Architectural-Symmetry-Detection-from-3D-Urban-Point-Clouds.pdf`.
Relevance: **low**.

- The conference paper that came before Xue 2019, which has no free PDF.
- **Input:** one roof photographed by a drone, 1.4 million points, more than 2,000 points/m².
- **Mechanism:** searches for a mirror plane by optimisation: it must be vertical, so only two numbers are unknown, and planes that are parallel or at right angles to an earlier one are preferred; the parts are then searched in the same way.
- Finds the main mirror plane in 24 seconds and all smaller ones in about ten minutes.
- Slightly better than voting for mirror planes: 94 against 91% of the points have a partner.
- Two mirrored dwellings share such a vertical plane, so this could find the axes in a row of mirrored houses (my inference).
- **Limits:** one building, mirror symmetry only, and evenly spread points.

### Zhu 2013

*Similarity-based global optimization of buildings in urban scene* ([link](https://doi.org/10.1117/12.2031520)).
**Not read in full**, because I could not download a free PDF: based on the abstract and on passages quoted by SciSpace.
Relevance: **high** (as far as I can tell).

- The closest to the central idea of the thesis: similar houses in a neighbourhood are used to improve each other's roof models.
- **Input:** points of a residential area in Salem, Oregon, about 5 points/m², with gable, hip and shed roofs.
- **Mechanism:** describes every roof as a graph of simple roof shapes and the way they connect; two roofs count as repeated above a similarity of 0.95 and as similar from 0.80.
- Repeated roofs are laid on top of each other with ICP, starting from the corners where ridges meet; in the authors' words, "the higher density point cloud of repeat roofs can be obtained, which contribute to the detection of small roof parts".
- Length, width and slope of repeated roof shapes are set to their average, and small shapes are lined up with the main one.
- I saw no figures for the improvement; OpenAlex lists no paper that cites this one.
- Seems to leave open: dwellings that touch, walls, differences between copies, and how much the merging gains (my assessment).

### Lu 2024

*LightUrban: Similarity based fine-grained instancing for lightweighting complex urban point clouds* ([link](https://doi.org/10.1111/cgf.15238)).
**Not read in full**, because I could not download a free PDF: based on the abstract and on the summary that SciSpace gives.
Relevance: **medium** (as far as I can tell).

- LightUrban: stores a city point cloud in less space by replacing similar buildings and trees by one representative.
- **Mechanism:** divides the cloud into buildings and trees, groups those of similar shape without labels, and computes the position, direction and size of every copy relative to its representative.
- The grouping is the same task as "same building project", but the aim is storage, so differences between copies are lost on purpose (my inference).
- Available through Wiley or the Eurographics library with a subscription.

### Fan 2017

*Detecting repetitive structures on building footprints for the purposes of 3D modeling and reconstruction* ([link](https://doi.org/10.1080/17538947.2016.1252433)).
**Not read in full**, because I could not download a free PDF: based on the abstract and on the summary that SciSpace gives.
Relevance: **medium** (as far as I can tell).

- Finds repeated structures of a building from its footprint alone, so that one can be modelled and then transferred to the others.
- **Mechanism:** rewrites the outline as a curve of its bends, in which every bay and recess becomes a separate shape, and groups the shapes that are alike.
- Needs no points, so it could show repeated bays in a row before any scan is opened (my inference).
- Free to read on the publisher's website in a browser; the site blocks scripts.

### Dehbi 2016

*Identification and modelling of translational and axial symmetries and their hierarchical structures in building footprints by formal grammars* ([link](https://doi.org/10.1111/tgis.12177)).
**Not read in full**, because I could not download a free PDF: based on the abstract and on the summary that SciSpace gives.
Relevance: **low** (as far as I can tell).

- Finds repeated and mirrored parts in building footprints and writes them down as rules, as preparation for reconstructing facades and roofs.
- **Mechanism:** trained classifiers decide which wall segments are shifted copies of each other and which parts of the outline are mirror symmetric; repeated and mirrored sequences then become the rules of a grammar.
- In 96 footprints with 445 repeated pairs, 97.8% of the pairs that it reports as repeated are right.

### Zhou & Neumann 2012

*2.5D building modeling by discovering global regularities* ([link](https://doi.org/10.1109/cvpr.2012.6247692)).
**Not read in full**, because I could not download a free PDF: based on the abstract.
Relevance: **low** (as far as I can tell).

- Finds planes and the regularities between them at the same time, and uses the regularities to correct the planes.
- **Input:** a scan of buildings from above, with one height per place.
- Regularities are equal directions and aligned positions of roof and facade planes; the abstract does not say whether they also hold between buildings.
- Zhu 2013 refers to it for this step.

## Papers from other fields, added later

These are discussed in [`other-fields.md`](other-fields.md).

### Benson 1999

*Tandem repeats finder: a program to analyze DNA sequences* ([link](https://doi.org/10.1093/nar/27.2.573)).
PDF: `Benson1999_Tandem-repeats-finder-a-program-to-analyze-DNA-sequences.pdf`.
Relevance: **high**.

- Finds stretches of DNA in which a piece is repeated directly after itself, also when the copies have changed since; neither the piece nor its length has to be known.
- **Mechanism:** looks for short exact matches at a common distance, lets that distance drift a little because letters can be inserted or lost, and tests whether there are enough matches and whether they are spread over the whole piece.
- The spread separates real rows of copies from one detail that occurs twice (pp. 3-4).
- The typical copy is found by majority vote, after which all copies are aligned with it again (p. 5).
- A row may be reported at up to three lengths, such as 26, 52 and 78; the shortest is not always chosen, because a longer one can fit much better (p. 5).
- Found a repeat in which only 74% of the letters match between neighbours and 7% are inserted or lost.
- A row of dwellings with extensions has the same structure: copies next to each other, each changed on its own (my inference).
- **Limits:** works on letters, so heights would have to be turned into classes first (my inference); has no real measure of significance yet, only a cut-off score from simulations.

### Yeh 2016

*Matrix profile I: all pairs similarity joins for time series* ([link](https://doi.org/10.1109/icdm.2016.0179)).
PDF: `Yeh2016_Matrix-Profile-I-All-Pairs-Similarity-Joins-for-Time-Series.pdf`.
Relevance: **medium**.

- Gives for every position in a series of numbers the distance to the most similar stretch elsewhere, and where that stretch is.
- The lowest values are the best repeats, the highest values the stretches that resemble nothing else (pp. 3 and 8).
- Places that few links between similar stretches pass over are boundaries between two kinds of pattern (p. 9).
- **Mechanism:** compares every stretch with all others through a Fourier transform, so the result is exact; the length of the stretch is the only setting, and no threshold is needed.
- 131,072 values took 15 minutes on a desktop of 2016; stopping early already gives a good answer.
- The code is public.
- A height profile along a street would be short by these standards: 1 km at 10 cm is 10,000 values (my arithmetic).
- **Limits:** one fixed length; every stretch is scaled to the same mean and spread, so absolute height is lost and flat stretches may turn into noise (last part my inference).

### Castaño-Díez & Zanetti 2019

*In situ structure determination by subtomogram averaging* ([link](https://doi.org/10.1016/j.sbi.2019.05.011)).
PDF: `CastanoDiez2019_In-situ-structure-determination-by-subtomogram-averaging.pdf`.
Relevance: **high**.

- Review of how many noisy and incomplete copies of a molecule in a 3D image of a cell are found, aligned, merged, sorted into types and checked.
- The same steps as in the thesis's pipeline, for copies that are also seen from a limited range of directions (first half my inference).
- Candidates can be placed along a known structure, such as a thread or a membrane, which also gives their rough direction; footprints and streets could do this for dwellings (last part my inference).
- The example to align with can be made from the copies themselves.
- Types are separated either after alignment, by comparing all pairs, or during it, by letting several examples compete for each copy.
- Two checks (Fig. 3, pp. 4 and 6): positions that started on a dense grid settle into a regular pattern, and structure outside the part used for alignment becomes visible too; with false copies everything stops at the edge of that part.
- **Limits:** a short review without figures on accuracy; images built of cubes, not points.

### Stagg 2014

*ResLog plots as an empirical metric of the quality of cryo-EM reconstructions* ([link](https://doi.org/10.1016/j.jsb.2013.12.010)).
Version: read as text from PubMed Central, without the figures and supplement; not in `local/papers/`.
Relevance: **high**.

- Shows how the sharpness of a merged model grows with the number of copies: one divided by the resolution follows a straight line against the logarithm of the number of copies.
- **Mechanism:** merges random subsets of growing size, 20 times each, and fits a line.
- Turning half or three quarters of the copies at random moved the line down and left the slope the same; small errors in position mainly made it flatter.
- A wrong model gives a clearly lower line, even if its resolution looks plausible.
- 7,727 selected copies gave 4.7 Å, 8,313 random ones 5.2 Å, and all 29,024 together 4.5 Å; in a second data set 20,580 selected copies were as good as all 70,725.
- The authors call the number of copies the most important factor.
- The same plot would answer how much each extra dwelling adds (my inference).
- **Limits:** thousands of copies, where a street has tens (last part my inference); there is no theory yet that explains the line.

### Scheres & Chen 2012

*Prevention of overfitting in cryo-EM structure determination* ([link](https://doi.org/10.1038/nmeth.2115)).
Version: read as text from PubMed Central, without the figure and supplement; not in `local/papers/`.
Relevance: **medium**.

- Shows that aligning all copies to one shared model makes the result look better than it is, because noise in the model pulls the copies towards it.
- On simulated data the reported resolution was 4.6 Å, while the true one was 7.8 Å.
- **Mechanism:** split the copies in two halves, align and merge each half on its own, and compare the two results.
- On three real data sets this gave a realistic figure and never a worse model; in one case the model was better.
- For merged dwellings this would estimate the accuracy without a dense reference scan (my inference).
- **Limits:** does not show errors that both halves share (my inference); very small sets may suffer from being split, according to the authors.

### Kil 2006

*Laser scanner super-resolution* ([link](https://doi.org/10.2312/SPBG/SPBG06/009-015)).
PDF: `Kil2006_Laser-Scanner-Super-resolution.pdf`.
Relevance: **medium**.

- Merges about 100 coarse scans of one object, each taken from a slightly different position, into one fine surface.
- **Mechanism:** aligns the scans, averages the heights in a finer grid, aligns every scan again with the result, and repeats this about five times; the first repeat helps most.
- The output grid was about four times finer than one scan, from 90 to 146 scans; details that no single scan shows became visible.
- Noise falls fast at first and slowly after that (Fig. 3, p. 4).
- The small random shifts matter: 100 scans from the same position gave less detail (p. 6).
- The pattern of points falls differently on every dwelling, which gives such shifts for free (my inference).
- Merging does not remove errors that occur in every scan.
- The authors expect the method to suit time-of-flight scanners well, the type used in aircraft (last part my addition).
- **Limits:** small objects at short range; results judged by eye.

### Evangelidis & Horaud 2018

*Joint alignment of multiple point sets with batch and incremental expectation-maximization* ([link](https://doi.org/10.1109/tpami.2017.2717829)).
PDF: `Evangelidis2018_Joint-Alignment-of-Multiple-Point-Sets.pdf`.
Version: the PDF is the preprint.
Relevance: **medium**.

- Aligns any number of point clouds at the same time, without choosing one of them as the example.
- **Mechanism:** assumes that all points come from one hidden cloud of soft balls, and estimates that cloud and the position of every set in turns.
- The hidden cloud is the merged model, and the size of each ball shows how well the sets agree there; large balls mostly hold stray points and can be removed.
- In the same way large balls could show where dwellings differ (my inference).
- With noise added, the error was 0.6 to 1.2 degrees, against 1.6 to 2.4 for the best other method; without noise the two were about equal.
- A faster version adds the sets one by one, with somewhat larger errors.
- **Limits:** needs a rough alignment or much overlap to start from; scans of single objects and rooms at short range.

### Henderson 2013

*Avoiding the pitfalls of single particle cryo-electron microscopy: Einstein from noise* ([link](https://doi.org/10.1073/pnas.1314449110)).
**Not read in full**: based on the abstract and on an automatic summary of the page at PubMed Central, where it is free to read in a browser.
Relevance: **medium** (as far as I can tell).

- Warns that searching very noisy images with an example can produce a merged model that looks like the example, even if the images contain nothing but noise.
- The same could happen when sparse points are searched with an ideal roof model (my inference).

## Added on 2026-12-23

### Nan 2015

*Template assembly for detailed urban reconstruction* ([link](https://doi.org/10.1111/cgf.12554)).
PDF: `Nan2015_Template-Assembly-for-Detailed-Urban-Reconstruction.pdf`, with two supplements.
Relevance: **high**.

- Adds windows, doors and arches to coarse building models by placing 3D templates on the walls; what follows from it for the thesis is in [`leads-nan2015.md`](leads-nan2015.md).
- **Input:** 6 to about 200 street-level photos per scene, the point cloud computed from them, a coarse model of boxes, and templates that a user draws on a photo.
- Assumes that the buildings share a style, which the authors call reasonable for buildings by the same developer (p. 3).
- **Mechanism:** first adjusts the boxes to fit both the points and the lines in the photos; then finds possible places for every template by comparing photos; then chooses the best set of places in one optimisation (0-1 linear programming).
- The choice rewards a good match, even spacing, covering the facade and using few groups, and forbids overlap (pp. 6-7).
- On 24 facades marked by hand it reached 93% overlap, against 85% for taking the best match first and 51% for an older way of comparing photos (p. 8).
- Templates made for one building also worked on others in the same style (Fig. 11).
- The copies are not merged: every copy gets the shape of the one hand-made template.
- **Limits:** flat facades only; templates made by hand; doors hidden behind trees are missed and not filled in (Fig. 12); overlap is measured in the photos, 3D accuracy is not measured.
- The weights were learned from hand-marked facades (p. 7); the paper does not say whether these are the same 24.

## Added on 2026-12-26

### Peethambaran & Wang 2017

*Enhancing urban façades via LiDAR-based sculpting* ([link](https://doi.org/10.1111/cgf.13097)).
PDF: `Peethambaran2017_Enhancing-Urban-Facades-via-LiDAR-Based-Sculpting.pdf`.
Relevance: **medium**.

- Adds windows, doors and balconies to coarse building models by cutting templates out of the walls or adding them; what follows from it for the thesis is in [`leads-peethambaran2017.md`](leads-peethambaran2017.md).
- **Input:** a coarse model (from Google Earth), a mobile laser scan of the same building, and flat templates drawn by a user, with a code per face for direction and depth.
- **Mechanism:** matches scan planes to walls; treats holes in the scan as windows (p. 5); cuts the wall into storeys and tiles between the holes; places the best-fitting template in every tile; evens out the spacing.
- Scores every storey by its likeness to its neighbours plus how much of it was scanned, and overwrites storeys less than 70% of the size of the best one (pp. 6-7).
- The best storey is copied, not merged with the others, so a real difference between storeys can be lost (last part my inference).
- One building of 4.7 million points got 520 windows from two templates (Fig. 15, Table 2); splitting that facade took 69 minutes.
- Leaves airborne data aside because it covers walls only partly (p. 1).
- **Limits:** flat walls with a regular grid; other ground or top floors must be flagged by hand; a user fine-tunes the alignment (p. 3); parts without any data can stay empty (p. 13).
- **Limits of the test:** no count of right and wrong windows and no 3D accuracy; the one fitting test uses a single model, where a window of 1.4 × 1.5 m scores almost as well as the right one of 1.9 × 2.5 m (read off Fig. 22).

### Becker & Haala 2009

*Grammar supported facade reconstruction from mobile LiDAR mapping* ([PDF](https://www.isprs.org/proceedings/XXXVIII/3-W4/pub/CMRT09_Becker_Haala.pdf)).
PDF: `Becker2009_Grammar-Supported-Facade-Reconstruction-from-Mobile-LiDAR-Mapping.pdf`.
Relevance: **high**.

- Learns the pattern of a facade where the scan is dense, and uses it to fill in the parts with few or no points.
- **Input:** a mobile laser scan of the centre of Stuttgart with points about 4 cm apart, and the city's coarse 3D model (p. 2).
- **Mechanism:** finds windows as holes in the scan and cuts them out of the coarse model; writes each storey as a string of wall and window tiles; finds sequences that occur more than once and turns them into rules with probabilities; applies the rules to the remaining walls.
- The rules come only from the dense part of the facade, which is found from the spacing of the points (p. 5).
- Also applied to houses without any scan, with rules from a few buildings nearby, and suggested for whole districts in one style (p. 6).
- Scans that are dense on one side of a building only, as in the Estonian data, are the same situation from the air (my inference).
- **Limits:** the filled-in facades are plausible guesses, not measurements; nothing is compared with a reference; flat facades only.
- The journal version is [Becker 2009](https://doi.org/10.1016/j.isprsjprs.2009.06.002), which I have not read.
