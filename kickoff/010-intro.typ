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

#subfigure(
  image("assets/lods.jpg"),
  caption: [CityGML LODs. From @Biljecki2016],
  label: (<fig:lods>)
)

In that same time period, a number of approaches to reconstructing buildings have been proposed and implemented.
Often, these models are built from point cloud (PC) data~--- #cite(<Romanengo2026>, form: "prose") #cite(<Krishnakumar2026>, form: "prose") list over 50 such methods.
These work by extracting salient lines, planes, volumetric primitives, or some combination of the three from the point cloud data and constructing a model from those.

It should be noted that PC data may come from several sources. Typically, those include:
- *Photogrammetry*, where a PC is obtained by performing Multi-View Stereo (MVS) or Structure from Motion (SfM) reconstruction on images;
- *Terrestrial laser scanning* (TLS), where a stationary scanner is used to capture the scene;
- *Mobile laser scanning* (MLS), where a mobile --- often mounted on a car or other vehicle --- is used;
- *Aerial laser scanning* (ALS), where a scanner is mounted on an airplane;
- *Unmanned aerial vehicle laser scanning* (UAVLS), where a scanner is mounted on a drone.



[...]

Point clouds innit
