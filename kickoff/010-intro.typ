#import "../proposal-template.typ": *
#import "@preview/gantty:0.5.1": gantt
#import "@preview/unify:0.8.1": num,qty,numrange,qtyrange

= Introduction

The past 25 years saw an ever increasing interest towards and a number of implementations of (semantic) 3D city models.
#cite(<Biljecki2015>, form: "prose") list a number of potential applications of these models, including visualisation, environmental and energy modelling, facility management, and urban planning.

In 2008, Open Geospatial Consortium (OGC) have released CityGML, the standard for encoding semantic 3D city models @OGC2008.
CityGML is currently on version 3.0, which is also supported by its lighter-weight encoding CityJSON @OGC2026.
A key feature of CityGML is its support for multi-scale representation~--- the ability to store and display the same object at multiple levels of detail (LODs) @Kolbe2009.
These range from LOD0~--- a 2.5D building footprint~--- to LOD4~--- detailed building exterior and interior (@fig:lods).

#figure(
  image("assets/lods.jpg"),
  caption: [CityGML LODs. From @Biljecki2016],
) <fig:lods>

In that same time period, a number of approaches to reconstructing buildings have been proposed and implemented.
Often, these models are built from point cloud (PC) data~--- #cite(<Romanengo2026>, form: "prose") #cite(<Krishnakumar2026>, form: "prose") list over 50 such methods.
These work by extracting salient lines, planes, volumetric primitives, or some combination of the three from the point cloud data and constructing a model from those.

It should be noted that PC data may come from several sources. Typically, those include:
- *Photogrammetry*, where a PC is obtained with Multi-View Stereo (MVS) or Structure from Motion (SfM) algorithms on images;
- *Terrestrial laser scanning* (TLS) uses a stationary laser scanner to capture the scene;
- In *mobile laser scanning* (MLS), a moving --- often mounted on a car --- scanner is used;
- In *aerial laser scanning* (ALS), the scanner is mounted on an aeroplane;
- In *unmanned aerial vehicle laser scanning* (UAVLS), the scanner is mounted on a drone.

The LOD of the reconstruction appears to be chiefly related to how the PC was acquired.
#cite(<Wysocki2024>, form: "prose") list a number of existing semantic city models.
Their research suggests that LOD3 is in practice only achieved from higher density, MLS scans --- ALS scans only enable LOD2.
This is corroborated by the surveys @Romanengo2026 @Krishnakumar2026: the only method for LOD3 reconstruction they list has been tested on synthetic and UAVLS, not ALS, scans @Zuo2023.
Additionally, there are methods for obtaining LOD3 by combining ALS scans with other data, commonly image data @Zhang2022 @Kelly2017 @Deblock2025.

Although ALS is arguably the most common data source --- e.g. most EU member states collect, and many publish, an ALS PC @vanderHeide2026 --- there are no methods for constructing LOD3 models from it.
This is most likely due to the characteristics of ALS: different surfaces of the building have different point densities (a roof is typically denser than a facade); and some surfaces, especially walls, can be completely absent from a PC due to the flight pattern of the aeroplane.
#notefigure(
  image("assets/als-pc-tower-back.png"),
  caption: [Example point cloud of a building.]
) <fig:tower>
@fig:tower shows an example of this: the roof has the highest point density, followed by the front facade; the rear facade is missing due to shadowing.
