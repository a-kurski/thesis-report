# Detecting repeated parts in unsegmented point clouds

*Copied from the GEO2022 Claude project (`claude/repeated-parts-point-cloud-literature.md`) on 2026-12-15. The papers listed here are not in `references.bib` unless added there separately.*

Finding many identical or near-identical parts in an unsegmented point cloud is a well-studied problem, filed under different names depending on whether one clean copy of the part is available. Without a template, geometry processing treats the repeated parts of a single object as *partial symmetries* or *structural regularity* and finds them by clustering the transformations that carry local surface patches onto each other ([Mitra 2006](https://doi.org/10.1145/1141911.1141924); [Pauly 2008](https://doi.org/10.1145/1399504.1360642)); robotics and scanning work calls the same task *unsupervised discovery of repetitive objects* and matches segments or keypoints of the scan against each other ([Shin 2010](https://doi.org/10.1109/robot.2010.5509914); [Abbeloos 2017](https://doi.org/10.1109/3dv.2017.00056)). With a template, or one instance cut out by hand, it becomes multi-instance object detection, now often posed as *multi-instance point cloud registration* ([Drost 2010](https://doi.org/10.1109/CVPR.2010.5540108); [Tang 2022](https://doi.org/10.1109/cvpr52688.2022.00655); [Zhang 2024a](https://doi.org/10.48550/arXiv.2411.07740)), or *exemplar-based retrieval* ([Chen 2019](https://doi.org/10.1680/icsic.64669.225)). Learned instance segmentation, reconstruction methods that exploit repeats, instancing of CAD models, and particle picking in cryo-electron tomography are close relatives.

The evidence points to a simple decision. If one instance can be isolated, even as a segment picked by hand ([Chen 2019](https://doi.org/10.1680/icsic.64669.225); [Oude Elberink 2014](https://doi.org/10.5194/isprsarchives-xl-3-239-2014)), template-driven methods are the most direct route, because pose voting and correspondence clustering return every copy without being told how many there are ([Drost 2010](https://doi.org/10.1109/CVPR.2010.5540108); [Tang 2022](https://doi.org/10.1109/cvpr52688.2022.00655)). If no instance can be isolated, the layout of the copies decides: transformation voting suits rigid copies in arbitrary poses ([Mitra 2006](https://doi.org/10.1145/1141911.1141924)), lattice fitting suits copies on a grid, a rotational array or a spiral ([Pauly 2008](https://doi.org/10.1145/1399504.1360642)), segment-and-match suits copies that break into the same segments ([Shin 2010](https://doi.org/10.1109/robot.2010.5509914)), and copies that differ slightly in shape call for co-occurrence analysis, which was built and scored for exactly that case ([Li 2015](https://doi.org/10.1109/3dv.2015.55)).

## Repeats without a template

### Transformation-space voting

The founding idea is that every pair of matching surface points votes for the transformation relating them, so repeated parts show up as dense clusters in transformation space. In [Mitra 2006](https://doi.org/10.1145/1141911.1141924), the surface is sampled uniformly, each sample gets a local frame from integrated principal curvatures, umbilic points are discarded because their frames are ambiguous, and samples with similar curvature signatures are paired through kd-tree range queries; each pair yields one point in a seven-dimensional space of uniform scale, rotation and translation. Mean shift locates the significant modes without a preset number of symmetries, and each candidate mode is checked by growing a surface patch under its transformation and refining it with ICP, whose residual also measures how exact the repetition is. The result is a symmetry graph of patches linked by transformations. On 2006 hardware, models of about 160,000 to 170,000 vertices took one to five minutes. The authors note three limits that matter for real scans: continuous symmetries (surfaces of revolution) trace curves rather than points in transformation space and are missed, deformation can hide a symmetry, and noise can hide small partial repeats.

Later work swapped dense point-pair votes for sparser, more distinctive evidence: a graph of salient surface features searched by randomized subgraph matching and verified with region-growing ICP ([Berner 2008](https://doi.org/10.2312/VG/VG-PBG08/001-008) (not read in full)), crease lines ([Bokeloh 2009](https://doi.org/10.1111/j.1467-8659.2009.01410.x) (not read in full)), and voting in a Lie algebra to recover whole orbits of a symmetry group ([Shi 2016](https://doi.org/10.1111/cgf.12978) (not read in full)). Partial symmetry detection has been scaled to city scans ([Kerber 2012](https://doi.org/10.1111/j.1467-8659.2012.03226.x) (not read in full)), and a preprint learns patch descriptors for partial symmetry by contrastive learning on geodesic patches ([Kobsik 2023](https://doi.org/10.48550/arXiv.2312.08230) (not read in full)). The survey by [Mitra 2013](https://doi.org/10.1111/cgf.12010) (not read in full) remains the best map of this branch.

### Regular grids and lattices

When the copies are arranged regularly, the cluster centres themselves form a lattice, and fitting that lattice makes detection more robust. [Pauly 2008](https://doi.org/10.1145/1399504.1360642) map pairwise similarity transformations into a two-dimensional space in which composing transformations becomes adding vectors, so translational grids, rotational arrays and rotation-plus-scaling spirals all become uniform lattices. A grid through the origin is fitted by Gauss-Newton with weights that tolerate missing elements and outlier clusters, and the repeated element is then extracted by region growing and simultaneous registration. Point clouds and meshes are both accepted, and the user supplies the sampling spacing but no prior knowledge of the element's size, shape or position. Dominant structures were still found after random pieces of a model were removed, and on an outdoor building scan two translational grids covered about 35,000 of 250,000 points. The method does not handle patterns whose step changes along the sequence (the elliptical Colosseum is the authors' example), non-commutative symmetry groups, or too few repetitions.

Facade scans allow a faster shortcut. Processing each scanner column as it arrives, [Friedman 2012](https://doi.org/10.1007/s11263-012-0575-y) fit the facade plane, read the vertical period of the windows from the discrete Fourier transform of a column signal, and localize each window by fitting a square wave; on five annotated scans this gave precision of 0.95 to 0.99 and recall of 0.93 to 0.95 at 3 to 16 µs per point, and replacing detected repeats by one representative removed 47 to 55% of the points. It assumes planar facades, a known vertical and vertically periodic, roughly axis-aligned windows. Other facade work fits interlaced grids to planar patches ([Previtali 2013](https://doi.org/10.5194/isprsannals-II-5-W2-241-2013) (not read in full)), partitions facades adaptively ([Shen 2011](https://doi.org/10.1145/2024156.2024218) (not read in full)) or couples segmentation with similarity detection ([Demir 2015a](https://doi.org/10.1145/2766923) (not read in full)). For near-identical copies on a deformed surface, intrinsic regularity detection looks for repetition on an intrinsic grid rather than a Euclidean one ([Mitra 2010](https://doi.org/10.1007/978-3-642-15558-1_29) (not read in full)).

### Segment-and-match discovery

The robotics line of work segments first and then searches for groups of segments that recur. [Shin 2010](https://doi.org/10.1109/robot.2010.5509914) adapt graph-based superpixel segmentation to 3D using normal similarity, describe each segment with spin images, shape distributions and shape factors, and grow pairs of hypotheses with a joint-compatibility branch-and-bound search that requires both the segment features and their spatial arrangement to agree; ICP then removes false matches. On 55 indoor laser scans containing 138 object instances, the method found 59% of the objects at 98% precision when an object had to span at least two segments; allowing single-segment objects raised discovery to 76% but cut precision to 51%. It assumes rigid, upright objects and depends on the segmentation parameters. The part-based extension treats an object as a constellation of parts ([Triebel 2010](https://doi.org/10.15607/rss.2010.vi.009) (not read in full)), and [Mattausch 2014](https://doi.org/10.1111/cgf.12286) (not read in full) scale the idea to office scans of 198 million points by compressing the cloud into near-planar patches, scoring patch similarity from shape and from the arrangement of neighbouring patches, and clustering the patches in an embedding.

Matching features within one scan avoids segmentation entirely. [Abbeloos 2017](https://doi.org/10.1109/3dv.2017.00056) match the SIFT keypoints of an RGB-D image against the same image, combine matches into triplets, filter the triplets with point-pair-feature and sidedness tests, compute a 6-DoF hypothesis per triplet, cluster the hypotheses with DBSCAN, and chain them into an object model that is finally matched against the remaining keypoints. On 234 images holding two to nine copies of an object, it reached precision 0.995 and recall 0.938 in about 0.8 s per image, where an image-only pairwise baseline reached 0.50 and 0.44. It needs textured objects, tends to merge regularly placed copies into one larger "object", and is confused by copies that share identical relative poses.

### Near-identical copies

Copies that vary in shape break the assumption that one rigid transformation relates them, and the method built for this case looks for co-occurring features instead. [Li 2015](https://doi.org/10.1109/3dv.2015.55) resample the cloud, build curvature-based invariant features, and run expectation-maximization to find feature pairs that co-occur consistently, assembling them into instances of recurring "building blocks" with no template, no preset number of instances and no prior segmentation; the spatial patterns of matched features are then embedded by multidimensional scaling and clustered with mean shift. Scored against annotated instances, it reached F-scores of 0.74 on an urban mobile-mapping set and 0.68 on a set of non-man-made shapes, against 0.55 and 0.48 for rigid ICP and 0.48 and 0.45 for symmetry-factored embedding. It misses copies deformed beyond what its features tolerate, cannot separate low-curvature blocks from the background, degrades under large changes in sampling density, and was not optimized for large data.

At the scale of surface patches rather than parts, self-similarity is used to compress, denoise and super-resolve scans: similar patches are found with a compact descriptor and replaced by, or averaged with, a shared representative ([Hubo 2008](https://doi.org/10.1016/j.cag.2008.01.012) (not read in full); [Guillemot 2012](https://doi.org/10.1109/3dimpvt.2012.71) (not read in full); [Digne 2014](https://doi.org/10.1111/cgf.12305) (not read in full); [Hamdi-Cherif 2017](https://doi.org/10.1111/cgf.13216) (not read in full)). One level up, [Ruhnke 2010](https://doi.org/10.1109/iros.2010.5649730) learn a dictionary of recurring local scans, sized by the Bayesian information criterion, and rebuild large laser-scanned environments from as few as 70 such "words"; more words cost memory and fewer cost accuracy.

## Instances of a known part

### Feature voting and pose clustering

Once one copy is available as a model, the standard non-learned tool is point-pair-feature voting. [Drost 2010](https://doi.org/10.1109/CVPR.2010.5540108) store every pair of oriented model points in a hash table keyed by a four-dimensional feature (one distance and three angles). In the scene, each sampled reference point is paired with the other points, and the matching model pairs vote in a two-dimensional accumulator over model point and rotation angle. Peaks are clustered into poses, and because several clusters can be returned, multiple instances come out naturally, provided at least one reference point lands on each copy. On synthetic multi-object scenes it detected 89.3% of objects at 1.3 s per object; on the Mian dataset it recognized 97.0% of objects with less than 84% occlusion, against 96.6% for tensor matching and 87.8% for spin images. Refinements followed ([Birdal 2015](https://doi.org/10.1109/3dv.2015.65) (not read in full); [Hinterstoisser 2016](https://doi.org/10.1007/978-3-319-46487-9_51) (not read in full); [Vidal 2018](https://doi.org/10.3390/s18082678) (not read in full)), and earlier descriptor-and-voting pipelines include spin images ([Johnson 1999](https://doi.org/10.1109/34.765655) (not read in full)), tensor matching ([Mian 2006](https://doi.org/10.1109/tpami.2006.213) (not read in full)), RANSAC on oriented point pairs ([Papazov 2011](https://doi.org/10.1007/978-3-642-19315-6_11) (not read in full)) and 3D Hough voting ([Tombari 2010](https://doi.org/10.1109/psivt.2010.65) (not read in full)).

### Multi-instance point cloud registration

The recent formulation registers one model cloud to every copy in a scene at once. [Tang 2022](https://doi.org/10.1109/cvpr52688.2022.00655) cluster putative correspondences directly: in a pairwise distance-invariance matrix, correspondences from the same rigid copy produce similar compatibility vectors, agglomerative clustering groups them, and a few rounds of fitting and reassignment give one pose per cluster, with no need to know the number of copies. On synthetic scenes with up to 20 copies and 10 to 50% outlier correspondences, this reached a mean F1 of 97% in about 0.6 s, where Progressive-X, T-Linkage and CONSAC reached 41%, 5% and under 1% in 9 to 87 s. Its accuracy is bounded by whatever feature matcher supplies the correspondences.

Learned successors make correspondences instance-aware ([Yuan 2022](https://doi.org/10.1007/978-3-031-20077-9_35) (not read in full); [Yu 2024](https://doi.org/10.1109/cvpr52733.2024.01854) (not read in full)) or first regress instance centres and then run pairwise registration on each proposal, masking out clutter and non-overlapping regions ([Zhang 2024a](https://doi.org/10.48550/arXiv.2411.07740), NeurIPS 2024). In Zhang's comparison, mean F1 on Scan2CAD was 92.6 for correspondence clustering, 93.4 for MIRETR and 94.8 for 3DFMNet, but on ROBI, a bin-picking set of densely stacked reflective parts, the same methods reached 28.9, 39.8 and 48.6, and even given ground-truth centres 3DFMNet stopped at 57.4. Dense piles of identical parts remain the hard case. A 2026 one-stage method aimed at stacked bins adds a rotation-invariant operator and centre-aware masks and reports mean precision on ROBI more than 10% above MIRETR ([Zhao 2026](https://doi.org/10.1109/tcsvt.2026.3662392) (not read in full)). The multi-model fitting literature supplies the baselines ([Toldo 2008](https://doi.org/10.1007/978-3-540-88682-2_41) (not read in full); [Magri 2014](https://doi.org/10.1109/cvpr.2014.505) (not read in full); [Isack 2011](https://doi.org/10.1007/s11263-011-0474-7) (not read in full); [Barath 2019](https://doi.org/10.1109/iccv.2019.00388) (not read in full); [Kluger 2020](https://doi.org/10.1109/cvpr42600.2020.00469) (not read in full)).

### Exemplar-based retrieval

When no CAD model exists, an instance cut from the scan can serve as the template. [Chen 2019](https://doi.org/10.1680/icsic.64669.225) train a per-point descriptor with a triplet loss on point clouds sampled from BIM models, segment the scan, let the user select one exemplar, slide a box of the exemplar's size over the scene, score each placement by feature correlation, and split detections into strong, weak and non-matches. On a five-storey building, it retrieved 117 elements at 96% precision and 82% recall; matching took 0.04 s once roughly 44 s of one-off preprocessing on 200,000 points was done, so a new exemplar can be tried almost instantly. One-shot localization networks pursue the same workflow ([You 2022](https://doi.org/10.48550/arXiv.2211.13392) (not read in full), preprint), and [Violante 2025](https://doi.org/10.1145/3721238.3730727) pick out instances of a text-named element in a Gaussian-splatting scene by clicking on learned contrastive features.

Two earlier systems do the same with hand-built models. [Oude Elberink 2014](https://doi.org/10.5194/isprsarchives-xl-3-239-2014) segment mobile-laser-scanning data into above-ground components, describe each by a height histogram and its bounding-box shape, and rank all components by correlation with one or more user-picked samples. On an 800 m road section of about 20 million points holding more than 300 objects in 13 classes, results hinged on segmentation quality and on how varied the samples were, and look-alikes such as traffic signs and traffic lights were confused. [Sunkel 2013](https://doi.org/10.1111/cgf.12040) learn a class from sparse corresponding points marked on a few examples, model the shapes and relative positions of its parts with one joint Gaussian, and retrieve the instances in large city scans by approximate inference; modelling the correlations between part shapes helped most for classes whose members vary, such as differently styled windows.

## Learning and neighbouring fields

### Instance segmentation and few-shot learning

Supervised 3D instance segmentation groups points through learned similarity ([Wang 2018a](https://doi.org/10.1109/cvpr.2018.00272) (not read in full); [Jiang 2020](https://doi.org/10.1109/cvpr42600.2020.00492) (not read in full)) and has been specialized to piles of identical industrial parts, where the class is known and only instances must be separated ([Xu 2022](https://doi.org/10.1016/j.neucom.2022.04.023) (not read in full)); it needs labelled training scenes. Open-world segmentation of bin images has been extended to give repeated copies of the same item one shared label ([Liu 2025](https://doi.org/10.1109/icra55743.2025.11128131) (not read in full)). Few-shot instance segmentation segments every instance of a class from a handful of annotated support scenes ([Ngo 2022](https://doi.org/10.1007/978-3-031-19818-2_32) (not read in full)), and unsupervised methods segment objects with no scene labels at all ([Rozenberszki 2024](https://doi.org/10.1109/cvpr52733.2024.01886) (not read in full); [Zhang 2026](https://doi.org/10.48550/arXiv.2605.27178) (not read in full), preprint). Deciding whether two detected objects are actually identical is itself a new task: [Yeshwanth 2026](https://doi.org/10.48550/arXiv.2603.24713) (preprint) classify object pairs from multiview images as identical, similar or different using DINOv2 features, on 76,700 annotated pairs from ScanNet++, reaching 49% IoU with ground-truth instances and 31% with predicted ones, with the "similar" class hardest at 18%.

### Repeats as a reconstruction prior

Repetition is also used to improve the data rather than only to label it. [Violante 2025](https://doi.org/10.1145/3721238.3730727) segment each instance of a user-named element in a Gaussian-splatting reconstruction, register the instances with dense 2D matches, PnP-RANSAC and ICP, and fit one shared representation with per-instance appearance offsets, so parts occluded on one copy are filled in from the others; registration error was 0.49° against 50.58° for FPFH, and PSNR on synthetic scenes rose from 24.4 to 27.6 dB. Users still have to name the repeated element. From a single image, identical objects in a pile can be posed jointly and used as extra views for inverse rendering ([Cheng 2023](https://doi.org/10.52202/075280-0752) (not read in full)). The point-cloud precedent is non-local consolidation of urban scans ([Zheng 2010](https://doi.org/10.1145/1833349.1778831) (not read in full)).

### Instancing in CAD and BIM models

When the object exists as a CAD, BIM or mesh model rather than a scan, the same problem is solved to save storage and rendering time: repeated components are found by shape matching and stored once, with a transformation per copy (Shikhare 2001 (not read in full; no DOI); [Cai 2009](https://doi.org/10.1145/1670252.1670283) (not read in full); [Ivson 2014](https://doi.org/10.1109/sibgrapi.2014.34) (not read in full); [Vonthron 2018](https://doi.org/10.1186/s40327-018-0061-x) (not read in full)). An unsupervised learned version reports models shrinking by up to 84% ([Figueiredo 2023](https://doi.org/10.1016/j.cag.2023.08.018) (not read in full)), and methods for B-rep models recover linear, circular and reflective patterns of repeated sub-parts ([Chiang 2016](https://doi.org/10.1007/978-3-319-33111-9_33) (not read in full)).

### Images and cryo-electron tomography

Image analysis has grouped repeated elements for three decades ([Leung 1996](https://doi.org/10.1007/bfb0015565) (not read in full); [Schaffalitzky 1998](https://doi.org/10.5244/c.12.2) (not read in full); [Hays 2006](https://doi.org/10.1007/11744047_40) (not read in full); [Park 2009](https://doi.org/10.1109/tpami.2009.73) (not read in full); [Pritts 2014](https://doi.org/10.1109/cvpr.2014.380) (not read in full); [Lettry 2017](https://doi.org/10.1109/wacv.2017.13) (not read in full)), including unsupervised detection of identical objects ([Cho 2010](https://doi.org/10.1109/cvpr.2010.5539777) (not read in full)) and class-agnostic counting from a few exemplars ([Lu 2019](https://doi.org/10.1007/978-3-030-20893-6_42) (not read in full); [Ranjan 2021](https://doi.org/10.1109/cvpr46437.2021.00340) (not read in full)). The closest 3D analogue outside geometry is particle picking in cryo-electron tomography, where many copies of one macromolecule must be located in a noisy volume: template matching by 3D cross-correlation ([Frangakis 2002](https://doi.org/10.1073/pnas.172520299) (not read in full); [Chaillet 2023](https://doi.org/10.3390/ijms241713375) (not read in full)) and deep metric learning that locates copies of a new reference without retraining ([Rice 2023](https://doi.org/10.1038/s41592-023-01878-z) (not read in full)) map directly onto template-based and exemplar-based detection in point clouds.

Three gaps stand out. Most template-free methods read here rest on one assumption about the copies: that they are rigid (transformation voting), regularly laid out (lattice fitting, facade periodicity) or cleanly segmentable (segment-and-match); the co-occurrence method that drops these assumptions still needs curved, feature-rich surfaces and even sampling ([Li 2015](https://doi.org/10.1109/3dv.2015.55)). Learned multi-instance registration degrades sharply in dense piles. And the benchmarks met here (synthetic ModelNet scenes, Scan2CAD, ROBI, indoor rooms, tabletop RGB-D images, road corridors) are mostly scenes of separate objects; the case of one scanned object carrying many repeated sub-parts is tested mainly on hand-picked models in the geometry-processing papers ([Mitra 2006](https://doi.org/10.1145/1141911.1141924); [Pauly 2008](https://doi.org/10.1145/1399504.1360642)), with the annotated urban and non-man-made sets of [Li 2015](https://doi.org/10.1109/3dv.2015.55) the nearest thing to a benchmark.

## Reference list by topic

### Symmetry and regularity detection

- [Mitra 2006](https://doi.org/10.1145/1141911.1141924): *Partial and approximate symmetry detection for 3D geometry*. Pair votes in transformation space, mean shift, patch growing.
- [Pauly 2008](https://doi.org/10.1145/1399504.1360642): *Discovering structural regularity in 3D geometry*. Lattices of similarity transformations.
- [Li 2015](https://doi.org/10.1109/3dv.2015.55): *Approximate 3D partial symmetry detection using co-occurrence analysis*. Unsupervised detection of near-identical building blocks.
- [Berner 2008](https://doi.org/10.2312/VG/VG-PBG08/001-008) (not read in full): *A graph-based approach to symmetry detection*. Feature graphs on point clouds, RANSAC subgraph search.
- [Bokeloh 2009](https://doi.org/10.1111/j.1467-8659.2009.01410.x) (not read in full): *Symmetry detection using feature lines*.
- [Bokeloh 2010](https://doi.org/10.1145/1833349.1778841) (not read in full): *A connection between partial symmetry and inverse procedural modeling*.
- [Lipman 2010](https://doi.org/10.1145/1833349.1778840) (not read in full): *Symmetry factored embedding and distance*.
- [Sunkel 2011](https://doi.org/10.1111/j.1467-8659.2011.01858.x) (not read in full): *Learning line features in 3D geometry*. User-trained features for partial symmetry detection.
- [Kerber 2012](https://doi.org/10.1111/j.1467-8659.2012.03226.x) (not read in full): *Scalable symmetry detection for urban scenes*.
- [Shi 2016](https://doi.org/10.1111/cgf.12978) (not read in full): *Symmetry and orbit detection via Lie-algebra voting*.
- [Podolak 2006](https://doi.org/10.1145/1179352.1141923) (not read in full): *A planar-reflective symmetry transform for 3D shapes*.
- [Martinet 2006](https://doi.org/10.1145/1138450.1138462) (not read in full): *Accurate detection of symmetries in 3D shapes*.
- [Kazhdan 2004](https://doi.org/10.1145/1057432.1057448) (not read in full): *Symmetry descriptors and 3D shape matching*.
- [Wang 2011](https://doi.org/10.1111/j.1467-8659.2011.01885.x) (not read in full): *Symmetry hierarchy of man-made objects*.
- [Tevs 2014](https://doi.org/10.1145/2601097.2601220) (not read in full): *Relating shapes via geometric symmetries and regularities*.
- [Zheng 2014](https://doi.org/10.1111/cgf.12309) (not read in full): *Recurring part arrangements in shape collections*.
- [Li 2008](https://doi.org/10.1016/j.cad.2007.06.007) (not read in full): *Detecting approximate symmetries of discrete point subsets*. Reverse engineering of CAD-like parts.
- [Li 2010](https://doi.org/10.1016/j.cad.2009.10.001) (not read in full): *Detecting design intent in approximate CAD models using symmetry*.
- [Combes 2008](https://doi.org/10.1109/cvpr.2008.4587605) (not read in full): *Automatic symmetry plane estimation of bilateral objects in point clouds*.
- [Ecins 2016](https://doi.org/10.1109/icra.2016.7487376) (not read in full): *Cluttered scene segmentation using the symmetry constraint*.
- [Nagar 2020](https://doi.org/10.1016/j.patcog.2020.107483) (not read in full): *3DSymm: robust and accurate 3D reflection symmetry detection*.
- [Hruda 2021](https://doi.org/10.1007/s00371-020-02034-w) (not read in full): *Robust, fast and flexible symmetry plane detection based on differentiable symmetry measure*.
- [Hruda 2023](https://doi.org/10.5220/0011622200003417) (not read in full): *Local reflectional symmetry detection in point clouds using a simple PCA-based shape descriptor*. Symmetries of parts within whole-scene scans.
- [Gao 2021](https://doi.org/10.1109/tvcg.2020.3003823) (not read in full): *PRS-Net: planar reflective symmetry detection net for 3D models*.
- [Shi 2020](https://doi.org/10.1145/3414685.3417775) (not read in full): *SymmetryNet*. Learned reflectional and rotational symmetry from RGB-D.
- [Kobsik 2023](https://doi.org/10.48550/arXiv.2312.08230) (not read in full): *Partial symmetry detection for 3D geometry using contrastive learning with geodesic point cloud patches*. Preprint.
- [Je 2024](https://doi.org/10.1145/3680528.3687682) (not read in full): *Robust symmetry detection via Riemannian Langevin dynamics*.
- [Mitra 2013](https://doi.org/10.1111/cgf.12010) (not read in full): *Symmetry in 3D geometry: extraction and applications*. Survey.
- [Liu 2010](https://doi.org/10.1561/0600000008) (not read in full): *Computational symmetry in computer vision and computer graphics*. Survey.

### Near-identical and deformed copies

- [Mitra 2010](https://doi.org/10.1007/978-3-642-15558-1_29) (not read in full): *Intrinsic regularity detection in 3D geometry*.
- [Ovsjanikov 2008](https://doi.org/10.1111/j.1467-8659.2008.01273.x) (not read in full): *Global intrinsic symmetries of shapes*.
- [Xu 2009](https://doi.org/10.1145/1661412.1618484) (not read in full): *Partial intrinsic reflectional symmetry of 3D shapes*.
- [Xu 2012](https://doi.org/10.1145/2366145.2366200) (not read in full): *Multi-scale partial intrinsic symmetry detection*.
- [Raviv 2010](https://doi.org/10.1007/s11263-010-0320-3) (not read in full): *Full and partial symmetries of non-rigid shapes*.
- [Mukhopadhyay 2016](https://doi.org/10.1109/icpr.2016.7899900) (not read in full): *Detection and characterization of intrinsic symmetry of 3D shapes*.
- [Wang 2019](https://doi.org/10.1111/cgf.13865) (not read in full): *Intrinsic symmetry detection on 3D models with skeleton-guided combination of extrinsic symmetries*.
- [Gal 2006](https://doi.org/10.1145/1122501.1122507) (not read in full): *Salient geometric features for partial shape matching and similarity*.
- [Bronstein 2011](https://doi.org/10.1145/1899404.1899405) (not read in full): *Shape Google*. Bag-of-features shape retrieval.
- [Sidi 2011](https://doi.org/10.1145/2024156.2024160) (not read in full): *Unsupervised co-segmentation of a set of shapes via descriptor-space spectral clustering*.
- [Hu 2012](https://doi.org/10.1111/j.1467-8659.2012.03175.x) (not read in full): *Co-segmentation of 3D shapes via subspace clustering*.
- [Chen 2024](https://doi.org/10.1145/3641519.3657528) (not read in full): *DAE-Net: deforming auto-encoder for fine-grained shape co-segmentation*. Learns deformable part templates.

### Self-similarity in point sets

- [Hubo 2008](https://doi.org/10.1016/j.cag.2008.01.012) (not read in full): *Self-similarity based compression of point set surfaces with application to ray tracing*.
- [Ruhnke 2010](https://doi.org/10.1109/iros.2010.5649730): *Unsupervised learning of compact 3D models based on the detection of recurrent structures*.
- [Guillemot 2012](https://doi.org/10.1109/3dimpvt.2012.71) (not read in full): *Non local point set surfaces*.
- [Digne 2014](https://doi.org/10.1111/cgf.12305) (not read in full): *Self-similarity for accurate compression of point sampled surfaces*.
- [Hamdi-Cherif 2017](https://doi.org/10.1111/cgf.13216) (not read in full): *Super-resolution of point set surfaces using local similarities*.
- [Hu 2019](https://doi.org/10.1109/tip.2019.2906554) (not read in full): *Local frequency interpretation and non-local self-similarity on graph for point cloud inpainting*.
- [Zeng 2020](https://doi.org/10.1109/tip.2019.2961429) (not read in full): *3D point cloud denoising using graph Laplacian regularization of a low dimensional manifold model*.

### Buildings and urban scans

- [Friedman 2011](https://doi.org/10.1109/3dimpvt.2011.35) (not read in full): *Real time detection of repeated structures in point clouds of urban scenes*.
- [Friedman 2012](https://doi.org/10.1007/s11263-012-0575-y): *Online detection of repeated structures in point clouds of urban scenes for compression and registration*.
- [Zheng 2010](https://doi.org/10.1145/1833349.1778831) (not read in full): *Non-local scan consolidation for 3D urban scenes*.
- [Shen 2011](https://doi.org/10.1145/2024156.2024218) (not read in full): *Adaptive partitioning of urban facades*.
- [Li 2011b](https://doi.org/10.1109/iccv.2011.6126329) (not read in full): *2D-3D fusion for layer decomposition of urban facades*.
- [Jiang 2011](https://doi.org/10.1109/iccv.2011.6126285) (not read in full): *Multi-view repetitive structure detection*.
- [Mesolongitis 2012](https://doi.org/10.1109/cvprw.2012.6238910) (not read in full): *Detection of windows in point clouds of urban scenes*.
- [Schack 2012](https://doi.org/10.1109/igarss.2012.6351541) (not read in full): *Lattice detection in persistent scatterer point clouds and oblique aerial imagery*.
- [Previtali 2013](https://doi.org/10.5194/isprsannals-II-5-W2-241-2013) (not read in full): *Automated detection of repeated structures in building facades*.
- [Tuttas 2013](https://doi.org/10.5194/isprsarchives-xxxviii-3-w22-131-2011) (not read in full): *Window detection in sparse point clouds using indoor points*.
- [Aijazi 2014](https://doi.org/10.5194/isprsannals-ii-3-1-2014) (not read in full): *Automatic detection and feature estimation of windows for refining building facades in 3D urban point clouds*.
- [Schack 2014](https://doi.org/10.1109/jstars.2014.2322394) (not read in full): *Exploiting regular patterns to group persistent scatterers in urban areas*. Lattices of windows in radar point clouds.
- [Srinivasan 2015](https://doi.org/10.5244/c.29.136) (not read in full): *Structural symmetries from motion for scene reconstruction and understanding*.
- [Díaz-Vilariño 2015](https://doi.org/10.3390/rs71115651) (not read in full): *Automatic detection and segmentation of columns in as-built buildings from point clouds*.
- [Demir 2015a](https://doi.org/10.1145/2766923) (not read in full): *Coupled segmentation and similarity detection for architectural models*.
- [Demir 2015b](https://doi.org/10.1109/iccv.2015.248) (not read in full): *Procedural editing of 3D building point clouds*.
- [Wang 2016](https://doi.org/10.1111/cgf.13024) (not read in full): *Automatic modeling of urban facades from raw LiDAR point data*. Repetition detection as energy minimization.
- [Zhou 2016](https://doi.org/10.5194/isprs-archives-xli-b5-749-2016) (not read in full): *Exploring regularities for improving façade reconstruction from point clouds*.
- [Wang 2018b](https://doi.org/10.1016/j.cad.2017.09.001) (not read in full): *Modeling indoor scenes with repetitions from 3D raw point data*.
- [Hao 2019](https://doi.org/10.1109/access.2019.2947537) (not read in full): *Saliency-guided repetition detection from facade point clouds*.
- [Xue 2019](https://doi.org/10.1016/j.isprsjprs.2018.12.005) (not read in full): *A derivative-free optimization-based approach for detecting architectural symmetries from 3D point clouds*.
- [Previtali 2019](https://doi.org/10.5194/isprs-archives-xlii-2-w9-631-2019) (not read in full): *Automated detection and layout regularization of similar features in indoor point cloud*.
- [Schnabel 2008](http://hdl.handle.net/11025/10920) (not read in full; no DOI): *Shape recognition in 3D point-clouds*. Query graphs of primitive shapes, such as all windows of a house (WSCG 2008).
- [Cohen 2012](https://doi.org/10.1109/cvpr.2012.6247841) (not read in full): *Discovering and exploiting 3D symmetries in structure from motion*.
- [Ceylan 2014](https://doi.org/10.1145/2517348) (not read in full): *Coupled structure-from-motion and 3D symmetry detection for urban facades*.
- [Thrun 2005](https://doi.org/10.1109/iccv.2005.221) (not read in full): *Shape from symmetry*.

### Discovering repeated objects in scans

- [Shin 2010](https://doi.org/10.1109/robot.2010.5509914): *Unsupervised discovery of repetitive objects*.
- [Triebel 2010](https://doi.org/10.15607/rss.2010.vi.009) (not read in full): *Segmentation and unsupervised part-based discovery of repetitive objects*.
- [Shin 2016](https://doi.org/10.1007/978-3-319-29363-9_4) (not read in full): *Unsupervised 3D object discovery and categorization for mobile robots*.
- [Mattausch 2014](https://doi.org/10.1111/cgf.12286) (not read in full): *Object detection and classification from large-scale cluttered indoor scans*.
- [Kim 2012](https://doi.org/10.1145/2366145.2366157) (not read in full): *Acquiring 3D indoor environments with variability and repetition*.
- [Nan 2012](https://doi.org/10.1145/2366145.2366156) (not read in full): *A search-classify approach for cluttered indoor scene understanding*.
- [Karpathy 2013](https://doi.org/10.1109/icra.2013.6630857) (not read in full): *Object discovery in 3D scenes via shape analysis*.
- [Endres 2009](https://doi.org/10.15607/rss.2009.v.015) (not read in full): *Unsupervised discovery of object classes from range data using latent Dirichlet allocation*.
- [Herbst 2011](https://doi.org/10.1109/iros.2011.6048714) (not read in full): *RGB-D object discovery via multi-scene analysis*.
- [Niigaki 2015](https://doi.org/10.1109/3dv.2015.20) (not read in full): *Segmentation of 3D lidar points using extruded surface of cross section*. Finds objects through repeated cross-sections.
- [Huang 2016](https://doi.org/10.1109/apsipa.2016.7820700) (not read in full): *Object discovery in depth images*.
- [Srivastava 2018](https://doi.org/10.1109/wacv.2018.00026) (not read in full): *Large scale novel object discovery in 3D*. Supervoxels embedded with a Siamese network.
- [Abbeloos 2017](https://doi.org/10.1109/3dv.2017.00056): *3D object discovery and modeling using single RGB-D images containing multiple object instances*.
- [Huang 2012](https://doi.org/10.1109/cvprw.2012.6238913) (not read in full): *Point cloud matching based on 3D self-similarity*.
- [Loiseau 2024](https://doi.org/10.1109/cvpr52733.2024.02633) (not read in full): *Learnable Earth Parser: discovering 3D prototypes in aerial scans*. Decomposes scans into a few learned prototype shapes.

### Model-based detection and pose voting

- [Ballard 1981](https://doi.org/10.1016/0031-3203%2881%2990009-1) (not read in full): *Generalizing the Hough transform to detect arbitrary shapes*.
- [Lamdan 1988](https://doi.org/10.1109/ccv.1988.589995) (not read in full): *Geometric hashing: a general and efficient model-based recognition scheme*.
- [Johnson 1999](https://doi.org/10.1109/34.765655) (not read in full): *Using spin images for efficient object recognition in cluttered 3D scenes*.
- [Mian 2006](https://doi.org/10.1109/tpami.2006.213) (not read in full): *Three-dimensional model-based object recognition and segmentation in cluttered scenes*.
- [Khoshelham 2007](https://www.isprs.org/proceedings/XXXVI/3-W52/final_papers/Khoshelham_2007.pdf) (not read in full; no DOI): *Extending generalized Hough transform to detect 3D objects in laser range data*.
- [Patterson 2008](https://doi.org/10.1007/978-3-540-88693-8_41) (not read in full): *Object detection from large-scale 3D datasets using bottom-up and top-down descriptors*.
- [Golovinskiy 2009](https://doi.org/10.1109/iccv.2009.5459471) (not read in full): *Shape-based recognition of 3D point clouds in urban environments*.
- [Rusu 2009](https://doi.org/10.1109/robot.2009.5152473) (not read in full): *Fast point feature histograms (FPFH) for 3D registration*.
- [Drost 2010](https://doi.org/10.1109/CVPR.2010.5540108): *Model globally, match locally: efficient and robust 3D object recognition*.
- [Knopp 2010](https://doi.org/10.1007/978-3-642-15567-3_43) (not read in full): *Hough transform and 3D SURF for robust three dimensional classification*.
- [Tombari 2010](https://doi.org/10.1109/psivt.2010.65) (not read in full): *Object recognition in 3D scenes with occlusions and clutter by Hough voting*.
- [Papazov 2011](https://doi.org/10.1007/978-3-642-19315-6_11) (not read in full): *An efficient RANSAC for 3D object recognition in noisy and occluded scenes*.
- [Aldoma 2012a](https://doi.org/10.1007/978-3-642-33712-3_37) (not read in full): *A global hypotheses verification method for 3D object recognition*.
- [Aldoma 2012b](https://doi.org/10.1109/mra.2012.2206675) (not read in full): *Point Cloud Library: three-dimensional object recognition and 6 DOF pose estimation*. Tutorial.
- [Velizhev 2012](https://doi.org/10.5194/isprsannals-i-3-179-2012) (not read in full): *Implicit shape models for object detection in 3D point clouds*.
- [Guo 2014](https://doi.org/10.1109/tpami.2014.2316828) (not read in full): *3D object recognition in cluttered scenes with local surface features: a survey*.
- [Huang 2014](https://doi.org/10.1109/wacv.2014.6836082) (not read in full): *Segmentation and matching: towards a robust object detection system*. Parts in industrial laser scans.
- [Salti 2014](https://doi.org/10.1016/j.cviu.2014.04.011) (not read in full): *SHOT: unique signatures of histograms for surface and texture description*.
- [Birdal 2015](https://doi.org/10.1109/3dv.2015.65) (not read in full): *Point pair features based object detection and pose estimation revisited*.
- [Erdős 2015](https://doi.org/10.1016/j.cirp.2015.04.026) (not read in full): *Recognition of complex engineering objects from large-scale point clouds*.
- [Hinterstoisser 2016](https://doi.org/10.1007/978-3-319-46487-9_51) (not read in full): *Going further with point pair features*.
- [Qiu 2016](https://doi.org/10.1109/3dv.2016.29) (not read in full): *Exemplar-based 3D shape segmentation in point clouds*.
- [Vidal 2018](https://doi.org/10.3390/s18082678) (not read in full): *A method for 6D pose estimation of free-form rigid objects using point pair features on range data*.
- [Lopez 2023](https://doi.org/10.1016/j.autcon.2023.105116) (not read in full): *Specific object finding in point clouds based on semantic segmentation and iterative closest point*.
- [Schnabel 2007](https://doi.org/10.1111/j.1467-8659.2007.01016.x) (not read in full): *Efficient RANSAC for point-cloud shape detection*. For parts made of primitives.
- [Li 2011a](https://doi.org/10.1145/1964921.1964947) (not read in full): *GlobFit*. Primitive fitting with global relations such as equal and parallel parts.
- [He 2017](https://doi.org/10.48550/arXiv.1703.03940) (not read in full): *A 3D object detection and pose estimation pipeline using RGB-D images*. Template matches clustered into multiple hypotheses; preprint.

### Multi-instance registration and model fitting

- [Tuzel 2005](https://doi.org/10.1109/iccv.2005.226) (not read in full): *Simultaneous multiple 3D motion estimation via mode finding on Lie groups*.
- [Toldo 2008](https://doi.org/10.1007/978-3-540-88682-2_41) (not read in full): *Robust multiple structures estimation with J-linkage*.
- [Isack 2011](https://doi.org/10.1007/s11263-011-0474-7) (not read in full): *Energy-based geometric multi-model fitting*.
- [Magri 2014](https://doi.org/10.1109/cvpr.2014.505) (not read in full): *T-linkage: a continuous relaxation of J-linkage for multi-model fitting*.
- [Barath 2019](https://doi.org/10.1109/iccv.2019.00388) (not read in full): *Progressive-X: efficient, anytime, multi-model fitting algorithm*.
- [Kluger 2020](https://doi.org/10.1109/cvpr42600.2020.00469) (not read in full): *CONSAC: robust multi-model fitting by conditional sample consensus*.
- [Avetisyan 2019](https://doi.org/10.1109/cvpr.2019.00272) (not read in full): *Scan2CAD: learning CAD model alignment in RGB-D scans*.
- [Tang 2022](https://doi.org/10.1109/cvpr52688.2022.00655): *Multi-instance point cloud registration by efficient correspondence clustering*.
- [Yuan 2022](https://doi.org/10.1007/978-3-031-20077-9_35) (not read in full): *PointCLM: a contrastive learning-based framework for multi-instance point cloud registration*.
- [Yu 2024](https://doi.org/10.1109/cvpr52733.2024.01854) (not read in full): *Learning instance-aware correspondences for robust multi-instance point cloud registration in cluttered scenes* (MIRETR).
- [Zhang 2024a](https://doi.org/10.48550/arXiv.2411.07740): *3D focusing-and-matching network for multi-instance point cloud registration* (3DFMNet, NeurIPS 2024).
- [Zhao 2026](https://doi.org/10.1109/tcsvt.2026.3662392) (not read in full): *High-precision multi-instance registration for stacked objects in bin-picking scenes*.
- [Cao 2022](https://doi.org/10.1016/j.cad.2021.103164) (not read in full): *Raw scanned point cloud registration with repetition for aircraft fuel tank inspection*. Registration despite thousands of repeated rivets.
- [Han 2025](https://doi.org/10.48550/arXiv.2501.02041) (not read in full): *MRG: a multi-robot manufacturing digital scene generation method using multi-instance point cloud registration*. Preprint.
- [Yang 2024](https://doi.org/10.48550/arXiv.2412.13735) (not read in full): *3D registration in 30 years: a survey*. Preprint.

### Bin picking and industrial scenes

- [Liu 2012](https://doi.org/10.1177/0278364911436018) (not read in full): *Fast object localization and pose estimation in heavy clutter for robotic bin picking*.
- [Hodan 2017](https://doi.org/10.1109/wacv.2017.103) (not read in full): *T-LESS: an RGB-D dataset for 6D pose estimation of texture-less objects*.
- [Drost 2017](https://doi.org/10.1109/iccvw.2017.257) (not read in full): *Introducing MVTec ITODD: a dataset for 3D object recognition in industry*.
- [Bregier 2017](https://doi.org/10.1109/iccvw.2017.258) (not read in full): *Symmetry aware evaluation of 3D object detection and pose estimation in scenes of many parts in bulk*.
- [Hodaň 2018](https://doi.org/10.1007/978-3-030-01249-6_2) (not read in full): *BOP: benchmark for 6D object pose estimation*.
- [Kleeberger 2019](https://doi.org/10.1109/iros40897.2019.8967594) (not read in full): *Large-scale 6D object pose estimation dataset for industrial bin-picking*.
- [Dong 2019](https://doi.org/10.1109/iros40897.2019.8967895) (not read in full): *PPR-Net: point-wise pose regression network for instance segmentation and 6D pose estimation in bin-picking scenarios*.
- [Yang 2021](https://doi.org/10.1109/iros51168.2021.9635871) (not read in full): *ROBI: a multi-view dataset for reflective objects in robotic bin-picking*.
- [Xu 2022](https://doi.org/10.1016/j.neucom.2022.04.023) (not read in full): *FPCC: fast point cloud clustering-based instance segmentation for industrial bin-picking*.
- [Liu 2025](https://doi.org/10.1109/icra55743.2025.11128131) (not read in full): *Segment any repeated object*. One shared label for repeated identical items in bins.
- [Labbé 2022](https://doi.org/10.48550/arXiv.2212.06870) (not read in full): *MegaPose: 6D pose estimation of novel objects via render & compare*.
- [Wen 2024](https://doi.org/10.1109/cvpr52733.2024.01692) (not read in full): *FoundationPose: unified 6D pose estimation and tracking of novel objects*.
- [Lin 2024](https://doi.org/10.1109/cvpr52733.2024.02636) (not read in full): *SAM-6D: segment anything model meets zero-shot 6D object pose estimation*.
- [Bosché 2010](https://doi.org/10.1016/j.aei.2009.08.006) (not read in full): *Automated recognition of 3D CAD model objects in laser scans and calculation of as-built dimensions for dimensional compliance control in construction*.
- [Huang 2013](https://doi.org/10.1109/3dv.2013.31) (not read in full): *Detecting objects in scene point cloud: a combinational approach*. Industrial plant scans.
- [Pang 2015](https://doi.org/10.2118/174069-ms) (not read in full): *Automatic 3D industrial point cloud classification and modeling*.
- [Sharif 2017](https://doi.org/10.1111/mice.12306) (not read in full): *Automated model-based finding of 3D objects in cluttered construction point cloud models*.
- [Corsia 2020](https://doi.org/10.5194/isprs-archives-xliii-b2-2020-391-2020) (not read in full): *Large scale 3D point cloud modeling from CAD database in complex industrial environments*.
- [Xie 2020](https://doi.org/10.1016/j.cad.2019.102805) (not read in full): *Aircraft skin rivet detection based on 3D point cloud via multiple structures fitting*. Rivet detection cast as fitting many circles at once.
- [Yoshiuchi 2019](https://doi.org/10.14733/cadaps.2020.575-584) (not read in full): *Detection of steel materials and bolts from point-clouds of power transmission pylon*.
- [Saydam 2021](https://doi.org/10.1109/access.2021.3120207) (not read in full): *A coarse-to-fine approach for rock bolt detection from 3D point clouds*.
- [Guo 2024](https://doi.org/10.1088/1361-6501/ad6e0d) (not read in full): *Automatic lockbolt detection method for riveting quality evaluation based on specific geometric feature descriptors of 3D point cloud*.

### Instancing in CAD, BIM and meshes

- Shikhare 2001 (not read in full; no DOI): *Compression of large 3D engineering models using automatic discovery of repeating geometric features*. Vision, Modeling and Visualization (VMV) 2001.
- [Cai 2009](https://doi.org/10.1145/1670252.1670283) (not read in full): *Exploiting repeated patterns for efficient compression of massive models*.
- [Wen 2013](https://doi.org/10.1155/2013/607086) (not read in full): *Automatic detection of repetitive components in 3D mechanical engineering models*.
- [Ivson 2014](https://doi.org/10.1109/sibgrapi.2014.34) (not read in full): *Instanced rendering of massive CAD models using shape matching*.
- [Chiang 2016](https://doi.org/10.1007/978-3-319-33111-9_33) (not read in full): *Identification of regularities in CAD part and assembly models*.
- [Vonthron 2018](https://doi.org/10.1186/s40327-018-0061-x) (not read in full): *Removing duplicated geometries in IFC models using rigid body transformation estimation and flyweight design pattern*.
- [Figueiredo 2023](https://doi.org/10.1016/j.cag.2023.08.018) (not read in full): *Unsupervised method for identifying shape instances on 3D CAD models*.
- [Sun 2026](https://doi.org/10.3390/geomatics6030051) (not read in full): *Affine-covariant mesh instancing for lightweight large-scale 3D scenes*.

### Exemplar, few-shot and unsupervised learning

- [Chen 2019](https://doi.org/10.1680/icsic.64669.225): *Exemplar-based building element retrieval from point clouds*.
- [Oude Elberink 2014](https://doi.org/10.5194/isprsarchives-xl-3-239-2014): *User-assisted object detection by segment based similarity measures in mobile laser scanner data*.
- [Sunkel 2013](https://doi.org/10.1111/cgf.12040): *A correlated parts model for object detection in large 3D scans*.
- [You 2022](https://doi.org/10.48550/arXiv.2211.13392) (not read in full): *One-shot general object localization* (OneLoc). Preprint.
- [Wang 2018a](https://doi.org/10.1109/cvpr.2018.00272) (not read in full): *SGPN: similarity group proposal network for 3D point cloud instance segmentation*.
- [Yang 2019](https://doi.org/10.48550/arXiv.1906.01140) (not read in full): *Learning object bounding boxes for 3D instance segmentation on point clouds* (3D-BoNet).
- [Qi 2019](https://doi.org/10.1109/iccv.2019.00937) (not read in full): *Deep Hough voting for 3D object detection in point clouds* (VoteNet).
- [Jiang 2020](https://doi.org/10.1109/cvpr42600.2020.00492) (not read in full): *PointGroup: dual-set point grouping for 3D instance segmentation*.
- [Schult 2023](https://doi.org/10.1109/icra48891.2023.10160590) (not read in full): *Mask3D: mask transformer for 3D semantic instance segmentation*.
- [Zhao 2021](https://doi.org/10.1109/cvpr46437.2021.00876) (not read in full): *Few-shot 3D point cloud semantic segmentation*.
- [Ngo 2022](https://doi.org/10.1007/978-3-031-19818-2_32) (not read in full): *Geodesic-Former: a geodesic-guided few-shot 3D point cloud instance segmenter*.
- [Zhao 2022](https://doi.org/10.48550/arXiv.2210.05593) (not read in full): *Prototypical VoteNet for few-shot 3D point cloud object detection*.
- [Takmaz 2023](https://doi.org/10.48550/arXiv.2306.13631) (not read in full): *OpenMask3D: open-vocabulary 3D instance segmentation* (NeurIPS 2023).
- [Rozenberszki 2024](https://doi.org/10.1109/cvpr52733.2024.01886) (not read in full): *UnScene3D: unsupervised 3D instance segmentation for indoor scenes*.
- [Huang 2024](https://doi.org/10.1007/978-3-031-72754-2_16) (not read in full): *Segment3D: learning fine-grained class-agnostic 3D segmentation without manual labels*.
- [Zhang 2024b](https://doi.org/10.1109/cvpr52733.2024.02669) (not read in full): *FreePoint: unsupervised point cloud instance segmentation*.
- [Zhang 2026](https://doi.org/10.48550/arXiv.2605.27178) (not read in full): *FoundObj: self-supervised foundation models as rewards for label-free 3D object segmentation*. Preprint (ICML 2026).
- [Jenkins 2023](https://doi.org/10.1109/wacv56688.2023.00302) (not read in full): *CountNet3D: a 3D computer vision approach to infer counts of occluded objects*.
- [Owusu 2026](https://doi.org/10.48550/arXiv.2608.23845) (not read in full): *Object counting across modalities: taxonomies, benchmarks, applications, and open challenges*. Survey preprint with a 3D section.
- [Yeshwanth 2026](https://doi.org/10.48550/arXiv.2603.24713): *Lookalike3D: seeing double in 3D*. Preprint.

### Reconstruction that exploits repeats

- [Violante 2025](https://doi.org/10.1145/3721238.3730727): *Splat and replace: 3D reconstruction with repetitive elements*.
- [Cheng 2023](https://doi.org/10.52202/075280-0752) (not read in full): *Structure from duplicates: neural inverse graphics from a pile of objects*.
- [Dobre 2026](https://doi.org/10.48550/arXiv.2604.20093) (not read in full): *FurnSet: exploiting repeats for 3D scene reconstruction*. Preprint.
- [Wu 2026](https://doi.org/10.48550/arXiv.2603.25985) (not read in full): *JRM: joint reconstruction model for multiple objects without alignment*. Preprint.

### Repeated patterns in images

- [Leung 1996](https://doi.org/10.1007/bfb0015565) (not read in full): *Detecting, localizing and grouping repeated scene elements from an image*.
- [Schaffalitzky 1998](https://doi.org/10.5244/c.12.2) (not read in full): *Geometric grouping of repeated elements within images*.
- [Liu 2004](https://doi.org/10.1109/tpami.2004.1262332) (not read in full): *A computational model for periodic pattern perception based on frieze and wallpaper groups*.
- [Hays 2006](https://doi.org/10.1007/11744047_40) (not read in full): *Discovering texture regularity as a higher-order correspondence problem*.
- [Park 2009](https://doi.org/10.1109/tpami.2009.73) (not read in full): *Deformed lattice detection in real-world images using mean-shift belief propagation*.
- [Cho 2009](https://doi.org/10.1109/iccv.2009.5459322) (not read in full): *Feature correspondence and deformable object matching via agglomerative correspondence clustering*.
- [Cho 2010](https://doi.org/10.1109/cvpr.2010.5539777) (not read in full): *Unsupervised detection and segmentation of identical objects*.
- [Wu 2010](https://doi.org/10.1007/978-3-642-15552-9_11) (not read in full): *Detecting large repetitive structures with salient boundaries*.
- [Agrawal 2012](https://doi.org/10.1145/2425333.2425379) (not read in full): *Detection and segmentation of approximate repetitive patterns in relief images*. Hand-carved, near-identical motifs.
- [Cai 2012](https://doi.org/10.1109/cvpr.2012.6247738) (not read in full): *Higher level segmentation: detecting and grouping of invariant repetitive patterns*.
- [Aiger 2012](https://doi.org/10.1111/j.1467-8659.2012.03023.x) (not read in full): *Repetition maximization based texture rectification*.
- [Torii 2013](https://doi.org/10.1109/cvpr.2013.119) (not read in full): *Visual place recognition with repetitive structures*.
- [Pritts 2014](https://doi.org/10.1109/cvpr.2014.380) (not read in full): *Detection, rectification and segmentation of coplanar repeated patterns*.
- [Lettry 2017](https://doi.org/10.1109/wacv.2017.13) (not read in full): *Repeated pattern detection using CNN activations*.
- [Rodriguez-Pardo 2019](https://doi.org/10.1016/j.cag.2019.06.010) (not read in full): *Automatic extraction and synthesis of regular repeatable patterns*.
- [Lu 2019](https://doi.org/10.1007/978-3-030-20893-6_42) (not read in full): *Class-agnostic counting*.
- [Ranjan 2021](https://doi.org/10.1109/cvpr46437.2021.00340) (not read in full): *Learning to count everything*.

### Other fields

- [Frangakis 2002](https://doi.org/10.1073/pnas.172520299) (not read in full): *Identification of macromolecular complexes in cryoelectron tomograms of phantom cells*. Template matching in 3D volumes.
- [Bepler 2019](https://doi.org/10.1038/s41592-019-0575-8) (not read in full): *Positive-unlabeled convolutional neural networks for particle picking in cryo-electron micrographs*. Learning from a few labelled copies.
- [Moebel 2021](https://doi.org/10.1038/s41592-021-01275-4) (not read in full): *Deep learning improves macromolecule identification in 3D cellular cryo-electron tomograms*. A correction to this paper has been published.
- [Chaillet 2023](https://doi.org/10.3390/ijms241713375) (not read in full): *Extensive angular sampling enables the sensitive localization of macromolecules in electron tomograms*.
- [Rice 2023](https://doi.org/10.1038/s41592-023-01878-z) (not read in full): *TomoTwin: generalized 3D localization of macromolecules in cryo-electron tomograms with structural data mining*.
- [Kirsh 2015](https://doi.org/10.1134/s1054661815030116) (not read in full): *Crystal lattice identification by coordinates of their nodes in three dimensional space*.
- [Dormagen 2024](https://doi.org/10.1088/2632-2153/ad8062) (not read in full): *Local classification of crystalline structures in complex plasmas using a PointNet*.
- [Widdowson 2026](https://doi.org/10.1137/25m1736657) (not read in full): *Pointwise distance distributions for detecting near-duplicates in large materials databases*.
- [Li 2012](https://doi.org/10.14358/pers.78.1.75) (not read in full): *A new method for segmenting individual trees from the lidar point cloud*.
- [Gené-Mola 2020](https://doi.org/10.1016/j.compag.2019.105165) (not read in full): *Fruit detection and 3D location using instance segmentation neural networks and structure-from-motion photogrammetry*.

Coverage: For the papers not marked "(not read in full)", what I read was an automatic summary of the full text, not the text itself: Pauly 2008 through its PubMed Central author manuscript, Li 2015, Ruhnke 2010, Sunkel 2013 and Oude Elberink 2014 through SciSpace's extraction from their full text, and the others through author, repository or arXiv copies; check any exact number against the paper before reusing it. Mattausch 2014 had no open copy, and the three papers without DOIs (Schnabel 2008, Shikhare 2001, Khoshelham 2007) could not be checked against Crossref; Berner 2008 and the arXiv preprints resolve at doi.org, but their retraction status was not checked.
