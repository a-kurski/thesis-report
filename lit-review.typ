#import "@preview/drafting:0.2.2"

== Reviews

@Romanengo2026 provide a review of methods for 3D city model reconstruction.
#drafting.margin-note()[TODO: reiew related lit]
They first list the methods of acquisition: photogrammetry, mobile/terrestrial laser scanning, aerial laser scanning, and mobile mapping systems.
They also mention DEM, DTM, DSM, nDSM #drafting.margin-note()[TODO: explain].
They describe the semantic 3D city models (also referred to as 3D urban models and 3D city models), illustrated by CityGML.
These models incorporate geometric --- shape and position of different real-world assets --- and non-geometric, or semantic aspects --- such as the nature and the structure of these assets.

#cite(<Romanengo2026>) divide the methods into four categories: those based on linear primitives, planar primitives, building-specific primitives, and hybrid methods based on a combination of the above.
The first of the two approaches are described as "bottom up"; the third as "top down"; and hybrid may be a combination of those.
Methods focused on _linear primitives_ extract edges or contours, and typically result in a construction of a wireframe model.
These methods are often developed for irregularly shaped buildings.
Methods focused on _planar primitives_ extract surfaces, whether planar or parametric, or polyhedra, and assemble those into a volumetric model.
Methods based on planar primitive extraction are said to be most common among those reviewed for the survey.
Methods focused on _building-specific primitives_ assume _a priori_ knowledge about the buildings and reconstruct them from a standard library of building elements, such as different types of roof shapes.
These elements are assembled together into a single 3D model of a building.
As their name suggests, _hybrid_ methods are a combination of two or more of the above --- often, the primitives are extracted and their conformance to the geometric or semantic rules is checked.

There are 21 line-based, 11 plane-based, 12 primitive-based, and 22 hybrid --- for a total of 56 --- reconstruction algorithms listed in the survey.
Notably, the survey includes several algorithms developed at TUDelft, including @Peters2022.
Others that caught my attention are @Liu2019 which is reported to be topology-based; @Akwensi2025 which uses a learning approach to deal with occlusions or noise in ALS data; and @Chen2024 which is a polyhedron-based approach (and apparently another improvement on Liangliang's PolyFit).

@Xu2021 is also a review but very poorly written one and of dubious usefulness.
Some of the issues it identifies as research gaps have been addressed in more recent papers reviewed by @Romanengo2026.

@Christodoulides2025 present a general review of 3D reconstruction methods and their history.
Doesn't strike me as super useful.

@Ketzler2020 carry out a review of the SotA of digital twins for cities.
Predominantly focused on the application rather than processing and implementation, it does demonstrate that digital twins become increasingly represented in the literature whereas the interest towards 3D city models is waning. #drafting.margin-note()[I've not checked if the trend persisted].
Another closely related concept is the city information model @Alashi2026.
@Jeddoub2024 is a review focusing on the integration of _semantic_ data in a digital twin and thus does not mention geometry at all.

@Ying2022 evaluate different approaches to 3D city representation for property valuation.
They believe that semantic 3D city models are among the most suitable #drafting.margin-note()[implied, not stated?] --- second only to BIM-based approaches --- for the use case given the relatively high geometric fidelity and extensibility.

@Riaz2023 provide a review of 3D city models specifically for disaster mitigation and management. Of broadly no use for me right now.

@Masoumi2023 review the urban digital twins and their maturity generally.
Their most relevant finding is that a digital twin can be based on representations of 3D city models.
No discussion of reconstruction methods.

@Jeddoub2024a discuss using semantic point clouds as to represent a digital twin.
They note that current approaches to creation and use of digital twin lack standardisation both in the semantic domain but also geometric domain --- that is, different approaches to reconstruction produce different models.

@Krishnakumar2026 believe that building and road reconstruction should be performed within the same workflow, and that road geometry can serve as a prior for recovering building geometry.
They provide a review of methods for both.
The majority of road reconstruction methods rely on TLS/MLS while building reconstruction methods are largely based on ALS.
For building reconstruction, they note that primitive-based methods are computationally efficient and can reliably handle noise but are less flexible and may not accurately reconstruct more complex/non-planar geometry.
Data-driven and polygonal surface reconstruction methods, on the other hand, can provide more detailed and more accurate geometry but are more computationally expensive.
More recent data-driven approaches successfully employ learning-based methods which are reported to be translatable between datasets.
@Krishnakumar2026 note that many of the approaches rely on the dataset being pre-processed (i.e. classified and segmented) or on other inputs such as a topographic map or footprints.

@Ye2026 is a high-level overview of semantic city models/digital twins and does not focus much on either modelling or application.
They do mention some AI advancements in modelling but sans any specifics.

@Wysocki2024 conduct a short review of existing 3D building reconstruction methods to develop new ones.
They note a growing interest towards LOD3 models and use of learning-based approaches in reconstruction of LOD2 models.

@Wang2018 is an older review on reconstruction techniques for different types of objects that can be found in the built environment: buildings, trees, roads, utilities, e.g. power lines, and free-form objects like statues.
For buildings, power lines, and bridges, ALS point clouds are commonly used.
Tree reconstruction is typically

== Single Papers

=== At TUDelft

@Ledoux2021 is an early country-wide LOD1 (?) semantic city model.
Note that it not only reconstructs the buildings but also waterways and land cover.



#bibliography("references.bib")
