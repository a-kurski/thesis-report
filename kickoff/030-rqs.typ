#import "../proposal-template.typ": *
#import "@preview/gantty:0.5.1": gantt
#import "@preview/unify:0.8.1": num,qty,numrange,qtyrange

= Research Questions

== Questions and Objectives

The main question of this thesis is:

_How to create an LOD3 semantic city model from aerial point clouds using symmetry in buildings?_

The following subquestions help answer significant aspects of the main question:
- *[RQ1]* _What kinds of symmetry patterns in buildings can be exploited for reconstruction?_ #note[unsure about wording]
- *[RQ2]* _How to detect patterns in ALS point clouds?_
- *[RQ3]* _How to perform LOD3 city model reconstruction?_ #note[narrow down to use case]
- *[RQ4]* _How to identify and model differences in buildings which otherwise match the pattern?_ #note[I don't like the wording]
- *[RQ5]* _How to best implement a repeated model in CityJSON/CityGML?_ #note[I don't like the wording and not sure if it even matters]
- *[RQ6]* _How to evaluate the quality of the reconstruction?_


== Scope

- *Data type:* Reconstruction _only_ from ALS is within scope.
  Sensor fusion (e.g. ALS + image data) or other PC sources are out of scope.
- *Reconstruction:* _Only_ reconstruction of the exterior is within scope.
  Interior reconstruction is out of scope.
  The aim is \~LOD3.1 per #cite(<Biljecki2015>, form: "prose").
- *Building type:* Repeated buildings --- such as terraces or modernist mass housing projects --- are within scope.
  Reconstructing "general", non-repeating buildings is out of scope.
- *Locations:* The following areas will be considered for reconstruction:
  - Väike-Õismäe, Tallinn, for high-rise, modernist mass housing.
  - Agnetapark, Delft; Zeeheldenkwartier, The Hague; and areas of Kralingen-Crooswijk or Prins Alexander, Rotterdam for terraced housing.
  - Bishopston and Totterdown, Bristol; Preston, Brighton; New Town, Edinburgh; and Willesden, London, also for terraced housing.
  Within these locations, areas containing a high number of repeating buildings of just a few types can be identified.
  More complex locations with few repeating buildings (even if the building morphology is correct), such as Delft's historic centre,  are out of scope.
- *Encodings:* `CityJSON` is within scope as the more user-friendly option.
  `CityGML` is out of scope.
