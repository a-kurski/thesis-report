#import "../proposal-template.typ": *
#import "@preview/gantty:0.5.1": gantt
#import "@preview/unify:0.8.1": num,qty,numrange,qtyrange

= Tools and Datasets

== Datasets

=== ALS Data

Point clouds of Tallinn, Estonia are published by the national Land and Spatial Development Board #note[https://geoportaal.maaruum.ee/est/ruumiandmed/korgusandmed/aerolaserskaneerimise-korguspunktid-p499.html].
Tallinn is captured approximately yearly and there are substantial differences year-on-year: different surveys are flown at different altitudes which results in different point densities #note[https://geoportaal.maaruum.ee/est/ruumiandmed/korgusandmed/aerolaserskaneerimise-korguspunktid/als-iv-ring-2021-2024-p855.html].
I will primarily use point clouds acquired from *low-altitude* (Estonian: "madal") surveys which have the highest density at #qty(18, "pt/m^2", per: "/").
Surveys with lower point densities may be used to evaluate how the pipeline performs on "worse" data.

Dutch point cloud data is available as part of the AHN survey #note[https://www.ahn.nl/dataroom] --- Rotterdam, Delft, and The Hague are all included in AHN6, its most recent version.
Minimum point density #note[https://docs.3dbag.nl/nl/overview/sources/] of AHN6 is #qty(10, "pt/m^2", per: "/").

In the UK, ALS data is collected and published separately by each country.
English ALS data is published by Defra #note[Department for Environment, Food and Rural Affairs; https://environment.data.gov.uk/survey]. It includes a country-wide survey with point density of ca.  #qty(2, "pt/m^2", per: "/") alongside other local surveys.
Scottish ALS data is published on the Scottish Remote Sensing Portal #note[https://remotesensingdata.gov.scot/data#/list]. Edinburgh has been captured during Phase V of the LiDAR for Scotland survey, which has the density of #qty(4, "pt/m^2", per: "/").

=== Other Datasets

Building3D #note[https://szusic.github.io/Building3D/] is a dataset/benchmark containing every building in Tallinn (and other Estonian cities). Its primary purpose is roof segmentation/reconstruction and the resulting models are LOD2-equivalent.

SensatUrban #note[https://github.com/QingyongHu/SensatUrban] is an UAVLS PC of parts of Cambridge, Birmingham; and York. Although the primary purpose of the dataset is PC annotation, I propose it may also be used to help assess the pipeline's performance on British data.

// UrbanBIS is interesting but I don't need more datasets especially those not matching ALS

== Tools

I have not yet decided on Python vs C++ (or both) --- I'm partial to Python but its CGAL bindings appear somewhat limited.
I suspect this decision will be made later in the project, guided by the specific needs and guidance from Ken and Ravi.
#note[
I do also expect that an LLM will be used to aid with production of the code which makes committing to a single language somewhat less relevant.
I am currently using Anthropic's Claude (see @app:ai-statement) but that might change.
]

For dealing with point clouds, I will likely use `CloudCompare` for visualisation and `laspy` (Python) or `LASlib` (C++) for processing.
//`Open3D` (which has good Python support and _some_ C++ support) can be used for point cloud registration.
`CGAL` would be my first choice for geometry reconstruction assuming C++. Individual function of `CGAL` appear to be available within disparate Python libraries.

For dealing with CityJSON, the official set of tools will be used: `ninja` for visualisation, `cjio` for handling CityJSON files, and `cjval` for schema validation.
Additionally, `val3dity` will be used for geometry validation.
