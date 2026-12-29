#import "../proposal-template.typ": *
#import "@preview/gantty:0.5.1": gantt
#import "@preview/unify:0.8.1": num,qty,numrange,qtyrange

= Tools and datasets used

== Datasets

The primary dataset (and thus the object of the reconstruction) will be the point clouds of Tallinn, Estonia, published by the national Land and Spatial Development Board: https://geoportaal.maaruum.ee/est/ruumiandmed/korgusandmed/aerolaserskaneerimise-korguspunktid-p499.html.
Tallinn is captured approximately yearly, with most recent survey collected in 2024.
However, not all surveys are equal as they are flown at different altitudes resulting in different point densities #note[https://geoportaal.maaruum.ee/est/ruumiandmed/korgusandmed/aerolaserskaneerimise-korguspunktid/als-iv-ring-2021-2024-p855.html]:
- point clouds acquired from *low-altitude* (Estonian: "madal") surveys have the highest density at #qty(18, "pt/m^2", per: "/") --- although judging by the file size, the density may be lower for older scans.
- point clouds acquired from *high-altitude*, or "default" (Estonian: "tava") surveys have a much lower density at ca #qtyrange(2, 4,  "pt/m^2", per: "/").
- point clouds acquired from *forestry* (Estonian: "mets") surveys have lower densities still, reported at below #qty(1, "pt/m^2", per: "/").
Different point densities may be used to evaluate (a) how well the pipeline performs on "worse" data and (b) how much it helps with the quality of reconstruction.

Unfortunately, Tallinn is rather low on terraced houses --- I'm not aware of any historical examples; there are occasional rows of terraces built as part of a greenfield development.
I am therefore planning to identify terraces in the Netherlands and use AHN6 (https://www.ahn.nl/dataroom) point cloud data to ensure the algorithm can reconstruct those too.
British ALS data (https://environment.data.gov.uk/dataset/2e8d0733-4f43-48b4-9e51-631c25d1b0a9) is unfortunately much lower density than either Estonian or Dutch --- like lower-density Estonian datasets, they may be used to test the pipeline's performance.

== Tools

Since specific data and tools have to be used, it's good to present these
concretely, so that the mentors know that you have a grasp of all aspects of the project.
