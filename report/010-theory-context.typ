#import "../template.typ": *

= Theory & Context

== 3D City Models

// #cite(<Wysocki2024>, form: "prose")

The idea of a 3D city model can be traced back to #cite(<Batty2000>, form:"prose" , supplement: [cited in #citet(<Biljecki2015>)]) who proposed that a 3D city model may be used for

- definition
- some earlier examples
- citygml
- LODs
- digital twins

== Point Clouds

== Reconstruction Methods <sec:reconstruction-methods>

The past two decades saw a large number of attempts at automatic reconstruction of building geometry --- the earliest example I could find comes from 2001 --- it is a semi-manual approach based on roof plane detection for a single building @Vosselman2001.
In the early 2010s, the first algorithms for city reconstruction start appearing.
#cite(<Romanengo2026>, form: "prose") and #cite(<Krishnakumar2026>, form: "prose") have recently conducted reviews of these algorithms.
#cite(<Wang2018>, form: "prose") present an earlier review describing algorithms for reconstructing different kinds of urban objects, not just buildings: trees, vegetation, power lines etc.

=== Reconstruction Pipeline

Both #cite(<Romanengo2026>, form: "author") and #cite(<Krishnakumar2026>, form: "author") identify a generic city model reconstruction pipeline: it consists of acquistion, preprocessing, classification, segmentation, and finally geometry reconstruction. #note(block-style: (fill: oklch(80%, 0.1052, 20.23deg), inset: 3pt))[to Ken: do you think this should perhaps become a subsection?]

+ During *acquisition*, the reality is captured such that it can be used for the later stages of the reconstruction pipeline.
  The geometry is most commonly reconstructed from point clouds, which are most commonly acquired via photogrammetry or laser scanning.
    - *Photogrammetry* is a collection of methods for reconstructing 3D geometry from 2D images (as the name suggests, photographs) --- the two most common are Structure from Motion (SfM) and Multi-View Stereo (MVS).
      Photogrammetric point clouds appear to be a relatively uncommon data source for 3D city models: only one method explicitly uses them as input #cite(<Li2021>, supplement: [cited in #cite(<Romanengo2026>, form: "prose")]).
    - *Laser scanning* is an active acquisition method which utilises lidar --- determining distance to object by shining a laser onto them and measuring the time it takes for the signal to return.
      Laser scanning is typically classified based on what the scanner is mounted onto: terrestrial laser scanning (TLS) if it is static and on the ground, mobile laser scanning (MLS) if it is mounted on a moving vehicle, and aerial laser scanning (ALS) if it is carried by an aeroplane or a drone.
      Sometimes, drone laser scanning (UAVLS — unmanned aerial vehicle laser scanning) is distinguished from ALS @Krishnakumar2026.
      ALS appears to be the most common data source for 3D city models.
  Additionally, several reconstruction methods rely on non-point-cloud datasets --- most commonly, building footprints represented as vector data #cite(<Romanengo2026>, supplement: [p.4]) and sometimes, aerial or street view imagery #cite(<Romanengo2026>, supplement: [p.16]).
+ *Preprocessing* is required as raw point cloud data may contain acquisition artefacts or be misaligned.
  It typically involves the following steps #cite(<Krishnakumar2026>, supplement: [p. 8836]):
  - *Registration* is the process of aligning several point clouds such that they best match.
    For ALS, registration is typically performed based on GNSS and telemetry information of the aeroplane, rather than as a dedicated postprocessing step.
  - *Denoising and outlier removal* refers to cleaning up the acquistion artefacts --- sensor noise, multipath errors, or others.
    The aim of this step is to best estimate the _true_ shape of the object, removing points that do not correspond to it.
  - *Downsampling* may be performed to reduce the storage and processing requirements of a point cloud.
    The methods presented by #cite(<Krishnakumar2026>, form: "author", supplement: [p. 8837]) are all designed to ensure a relatively uniform point distribution and preserve geometric fidelity.
+ *Classification* (#cite(<Krishnakumar2026>, form: "author") use the term _semantic segmentation_) describes assigning different points in the PC to different classes.
  The typical classes are e.g. ground, building, or vegetation #cite(<Asprs2025>, supplement: [sec. 2.5.1]).
  (#cite(<Krishnakumar2026>, form: "author") present several learning-based approaches for point cloud classification.
  There are also deterministic, purely geometry-based approaches @Bremer2013 which are not mentioned by #cite(<Krishnakumar2026>, form: "author").
  Classification typically precedes segmentation, but the order may vary in practice.
+ *Segmentation* is the process of assigning objects of the same class to different object instances (#cite(<Krishnakumar2026>, form: "author") use the term _instance segmentation_).
  #cite(<Romanengo2026>, form: "author") mention different approaches to segmentation, typically clustering- or learning-based.
  Some algorithms appear to rely on the footprint dataset for segmentation.
+ *Geometry Reconstruction* is the final step of the pipeline, described in detail in @sec:reconstruction-approaches.
  It involves finding geometric primitives --- lines, planes, or volumetric primitives --- which best fit the shape of the point cloud.

=== Approaches to Geometry Reconstruction <sec:reconstruction-approaches>

The approaches to 3D city model reconstruction are broadly categorised into data-driven, model-driven, and hybrid @Wang2018 @Romanengo2026 @Krishnakumar2026.
Data-driven approaches reconstruct the geometry purely based on point cloud information by fitting linear and planar primitives to it; model-driven approaches instead construct the building model from (a limited set of) primitives.
Hybrid approaches combine the two, e.g. they often use data-driven reconstruction for roofs and extrude them to form walls of the building where point cloud data is more sparse.
The surveys somewhat disagree on the exact categories or which methods should be assigned to each --- for instance, #cite(<Krishnakumar2026>, form: "author") do not distinguish hybrid methods from purely model-driven ones --- below, I'll broadly follow the classification established by #cite(<Romanengo2026>, form: "prose").

==== Data-Driven Approaches #note[TODO SHORTEN THE FUCK OUT OF THIS]
#cite(<Romanengo2026>, form: "author") separate the data-driven reconstruction methods --- which they call _bottom-up_ --- into those focused on extracting linear features and those focused on extracting planar features.

The majority of *linear primitive-based methods* are usually 2.5D methods: they extract the building's foot- or roofprints and extrude the building's elevation within those.
An early example of such an approach is presented by #cite(<Poullis2013>, form: "prose"): the edges of the roofs and smaller roof features are extracted, regularised/simplified, and extruded down to the ground level for what's in essence an LOD1 model.
An evident shortcoming of this approach is the handling of sloping or curved roofs, which are represented with layers of cascading horizontal planes.
The algorithm has subsequently been improved by #cite(<Chen2017>, form: "prose") and later again by #cite(<Poullis2020>, form: "prose"), but the improvements do not seem to address the layering effect.

A "reverse" method --- utilised e.g. by 3dfier @Ledoux2021 --- uses existing linear features, extracted for instance from a topographic map, and forms extruded polyhedra based on elevation data obtained from a point cloud.
An advantage of such an approach is in using an external dataset for classification and segmentation which allows for consistent LOD in reconstructed buildings.
A topographic map also contains other types of surfaces which can thus also be reconstructed as volumetric 3D objects.

A significant portion of the approaches partition the roof further into individual roof planes.
#cite(<Li2016>, form: "prose") extract these from the height map, similar to #cite(<Poullis2013>, form: "prose").
Several approaches instead extract candidate planes with dual contouring @Sun2013 @Zhang2018.
One of the approaches @Xu2017 uses the detected edges to infer the topological relationship between the roof planes similarly to some of the model-driven methods (see @sec:reconstruction-model-driven).
#cite(<Bauchet2024>, form: "prose") offer the most recent implementation of this concept: they first represent the roof as a planar partition based on planes detected and then regularise the vertices of the polygons before lifting them back into 3D.
The resulting models are simpler and with fewer short edges than the competition.

A few of the linear primitive-based methods do offer full or near-full 3D.
#cite(<Yi2017>, form: "prose") extract polygon boundary of both walls and roofs, partition the building into vertical slices and extract each as a simple extrusion before merging them.
A similar approach is employed by #cite(<Wu2017>, form: "prose") and #cite(<Song2015>, form: "prose") who extract horizontal isocontours of the building at regular intervals and then constructing the surface between them.
While this should support full 3D models, #cite(<Wu2017>, form: "author") assume that a building can only get wider towards the base and thus the results are 2.5D only.

#cite(<Zuo2023>, form: "prose") perform LOD3 reconstruction by extracting boundaries between different surfaces from a point cloud.
They do so by performing hierarchical segmentation: a learning model assigns labels to points of the point cloud --- "hierarchical" here means that e.g. "window" is essentially a sub-label of "wall". #note[this is some of my worst writing ever I'm afraid]
The approach is demonstrated to work on high density RGB point clouds obtained either synthetically (from a 3D model) or with a UAV.

*Planar primitive-based methods* can extract planes in all 3-dimensions --- including vertical walls, not just roofs.
However, some methods only focus on roof and/or footprint extraction @Teo2019 @Nys2020 @Dehbi2020 @Bizjak2023.

An early example of a fully 3D method has been developed by #cite(<Li2016a>, form: "prose") assuming a Manhattan-world hypothesis. #note[explain what Manhattan world is?]
The algorithm appears to have been the foundation for PolyFit which offers reconstruction of polyhedral 3D objects @Nan2017.
PolyFit works by finding candidate planes with RANSAC, pairwise intersecting them, and only keeping regions which serve as the object's boundary.
Initially designed for different kinds of objects, PolyFit has later been adapted specifically for reconstructing city models @Huang2022 @Chen2022 @Chen2024.
#cite(<Liu2024>, form: "prose") adopt a conceptually similar approach; however, they predict the vertices on which planes intersect using CNNs instead of extracting the planes first.

==== Model-Driven Approaches <sec:reconstruction-model-driven> #note[ALSO PROBABLY SHORTEN THIS]
Model-driven reconstruction methods (#cite(<Romanengo2026>, form: "author") call these _top-down_) all utilise a library of predefined primitives --- usually volumetric or multisurface primitives in 3D.
In most cases, the primitives represent different roof shapes #note[figure?].
These primitives are fit to the model by adjusting their dimensions and orientation; extruded to obtain three-dimensionality (if they are not already three-dimensional); and merged into one solid.
These approaches can help ensure the validity of the resulting building geometry. #note[my inference --- need to check if supported by lit]

The approaches adopted by #cite(<Xiong2015>, form: "prose") and #cite(<JarzabekRychard2016>, form: "prose") represent roof shapes as dual graphs of the roof's typology: a node is dual to a roof plane, and an edge denotes that two roof planes are adjacent to each other.
A graph of a building's roof is decomposed into graphs for the primitives.
The corresponding roof structures are then reconstructed and assembled into one building.
#cite(<JarzabekRychard2016>, form: "prose", supplement: [p. 8]) note that the approach is highly sensitive to the accuracy of detecting roof planes and inferring the topological relationships --- an error there may result in an "impossible" roof structure.

#cite(<Li2022>, form: "prose") suggest that a RANSAC-MPR (RANSAC, Multi-Primitive Based) approach is advantageous when dealing with an incomplete dataset.
Their primitives are limited to only 4 roof shapes: shed (single-pitch), gable, hip, and pyramid.
When testing the classification of roofs, the algorithm achieves a 98% accuracy --- several pyramid roofs are misidentified as hip which is likely due to a relative similarity in their appearance.
#cite(<Li2022>, form: "author") claim that, assuming roof symmetry, holistic roof fitting can result in accurate reconstruction even with one or two roof faces missing --- it is unclear whether this specific claim is tested on real data. #note[TODO figure?]
The recovered primitives are joined using boolean operations.
// The authors validate their approach on the Vaihingen #note[TODO explain earlier what that is?] dataset.
// On the dataset's Area 3 which consists largely of simple roof shapes, RANSAC-MPR achieves a correctness score of 100% and a vertical accuracy of 17.6cm.
// However, the completeness of segmentation is lower at 86.2% and planimetric error is relatively high at 86cm, suggesting the method struggles with roof- or footprint accuracy. #note[this detail is probably superfluous?]

The majority of model-driven approaches utilise multi-polygonal or polyhedral primitives but sometimes, other parametric shapes are used.
#cite(<Poullis2009>, form: "prose") use ellipsoidal and planar primitives in addition to the library of roof shapes.
This allows for a higher-fidelity reconstruction of, for instance, cathedral roofs or sports stadiums. #note[TODO figure?]

==== Hybrid Approaches #note[I DON'T UNDERSTAND WHY CERTAIN APPROACHES ARE HYBRID AAHHHH]
As the name suggest, hybrid approaches combine features of the above methods.
For example, #cite(<Lafarge2012>, form: "prose") #cite(<Xu2020>, form: "prose") combine model- and data-driven approaches by using cylinders, spheres, and cones if a good fit cannot be achieved for a plane.
The shape of the primitive is inferred through iterative optimisation.
Where no good fit is found, the surface is represented with a mesh instead.

#cite(<Liu2019>, form: "prose") propose an improvement to PolyFit by also detecting lines.
This allows to better infer the topological relationships between planes and therefore aids the accuracy and completeness of the final model.

#cite(<Sun2024>, form: "prose") combine several approaches described above.
They extract roof planes; reconstruct the topological relationships between them as a graph; and infer vertical surfaces from said graph.
Although plane extraction is performed as an intermediate step, the final model is wireframe only.

#cite(<Akwensi2025>, form: "prose") address point cloud completeness by using a deep learning approach to fill the missing regions --- shadowing is a common problem with ALS.
Building is reconstructed as a polygonal model based on corner detection in the upsampled model.

#cite(<Chen2024>, form: "prose") propose PolyGNN, a neural network-based successor to PolyFit.
Like PolyFit, it fits planes to the point cloud.
Unlike Polyfit, it uses space partitioning --- instead of operations on plane segments, it performs operations on half-spaces.

#cite(<Song2021>, form: "prose") propose improvement to reconstruction of curved --- cylindrical, conical, or spherical --- surfaces by deforming primitives to better fit the shape.

#cite(<Wen2019>, form: "prose") combine ALS, TLS, and oblique imagery to construct textured LOD3 city models.
The roofs and main facade features are extracted from point clouds and smaller features are extracted from oblique imagery.
The topology of the features is subsequently refined and a polygonal model is produced.

@Bauchet2019 is a recent adaptation of 2.5D linear feature-based approaches.

#cite(<Peters2022>, form: "prose") employ a purely geometric method on a point cloud with known building footprints which combines planar and linear primitives.
First, the roof planes within the footprint are extracted using region growing.
Then, the boundaries of said planar regions are extracted based on either plane extent or plane intersections, and they are then regularised so that the roof planes form a planar partition when projected onto the XY-plane.
For the LOD2 reconstruction, the partitions are extruded from the ground up to the corresponding roof plane in 3D.
#cite(<Yarroudh2024>, form: "prose") claim that this method is best suited for building reconstruction from ALS data.


== Pattern Recognition

=== Repeated Patterns in Buildings

#cite(<Zhu2013>, form: "prose") combine several of the approaches seen in @sec:reconstruction-methods.
For each building in the dataset, they construct a graph of the roof's topology --- except each node in the graph represents a roof primitive rather than a plane.
Based on the graphs and the dimensions of each primitive, similar buildings are detected.
Performing global optimisation and registration using ICP on similar roofs improves the accuracy of reconstruction by reducing RMSE from 0.045m to 0.010m and outlier ratio from 1.55% down to 0.07%.

#cite(<Nan2015>, form: "prose") perform 3D building reconstruction from photogrammetric point clouds and images.
They detect facade details from images and augment the reconstruction by fitting facade elements onto it.
The reconstruction here is demonstrated on one building, and the facade elements are modelled by hand rather than reconstructed based on point cloud geometry.


== Mass Housing

The term _mass housing_ is conventionally used to describe a government- or company-led large housing developments meant to house #note[too many "houses" in a row] a large number of people, often with the aim of improving their living conditions @Glendinning2021 @Urban2012.
While this definition accurately describes the social aspect of mass housing, it does not describe the morphological similarities often found among these projects. #note[TODO: ask about writing style]
The traits of mass housing suggested by #cite(<Kwofie2014>, form: "prose") appear more relevant within the context of this thesis:
#quote[The design and construction of standardised multiple domestic house-units usually in the same or several geographical locations, executed within the same project scheme and under the same management and contract.]
"Same project scheme" is of particular use as it #note[supposedly~--- the thesis is about figuring this out] enables densifying point clouds of buildings constructed according to the same project.
#note[TODO: consider rewriting]
In the examples listed below, the emphasis is placed on this condition regardless of the details of the developer, contractor, or the contractual relationship between the two.

=== Early Examples

The early examples of proto-mass housing don't fully meet the current definitions but are still of interest.
These projects are often a response to the rapid urbanisation during the Industrial Revolution: as workers and their families relocated to the cities, the housing demand grew.
The examples from this chapter mainly come from the United Kingdom #note[Partly due to my being familiar with the UK, partly due to the relatively high number of sources], where extant buildings best represent the "same scheme"; and can also be viewed as precursors to subsequent building morphologies.

==== Tenements
Scottish tenements #note[In Scottish English, _tenement_ seemingly describes _any_ block of flats, typically one with stairway (instead of corridor or gallery) access. Outside of Scotland, it is often a derogatory term for low-income housing.]~--- found in Glasgow and Edinburgh~--- are a precursor to a modernist block of flats.
They commonly have a single entrance opening to a staircase which leads to flats: typically, the same floor layout (and externally, the same fenestration or façade details) would get replicated vertically.
Originally constructed to save space within the defensive walls of the Edinburgh Old Town, the tenement has become a common response to the housing needs due to urbanisation alongside the terrace. #note[TODO cite]

Outside of Scotland, blocks of flats are commonplace in Paris, constructed as a part of Haussmann's masterplan. #note[TODO cite]
They are found in other cities too, but seemingly with little to no coordination between designers of neighbouring properties.

==== Terraces
A terrace, sometimes also called a townhouse or a row house, refers to a single family house located in a row of at least 3 such houses adjoining one another.
In the UK, the earliest terraced houses can be traced back to the early XVIII century when they were built for the upper class, often as a part of a bigger architectural composition #cite(<HistoricEngland2020>, supplement: [pp. 3--4]).
The early Georgian terraces are mainly associated with London and Bath (with some examples found in other cities too); by early XIX century, the terraced house has spread to other cities from Leeds and York to Exeter and Brighton.
In the Victorian era, the terrace has become largely associated with the working class~--- the developers would speculatively build large areas of terraced housing in anticipation of the workers' moving into the city~--- though some middle-class terraces persisted still #cite(<HistoricEngland2020>, supplement: [pp. 5--6]).
The post-1875 speculative developments are known as _byelaw terraces_, denoting their compliance with the Public Health Act 1875.
Although largely standardised, there are some regional variations to the terrace typology, observed e.g. between London and northern England.
The popularity of a terrace has declined after the First World War and a large number of them were damaged or destroyed in WWII~--- thus, a terrace was succeeded by a (semi-)detached house and later, a block of flats @HistoricEngland2019.
Still, a terraced house remains a part of British vernacular, with modernist and contemporary takes on this morphology.

A terrace, however, is not exclusively British, as the early builders were inspired by architecture of continental Europe.
One such early example is Place des Vosges #note[TODO cite] in Paris, built in the early XVII century.
A _coron_ can be considered the Belgian/northern French @MissionBassinMinier @UNESCOWorldHeritageCentre counterpart to the British byelaw terrace as corons were also built to house large number of workers.

In the Netherlands, over half the population lives in a terraced house @Hulsman2019.
The Dutch terrace first appeared in the XIX century~--- like in the UK, in response to industrialisation and urbanisation~--- and remains a common housing typology today.

=== Block of Flats

=== Suburbs
