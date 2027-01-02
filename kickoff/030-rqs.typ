#import "../proposal-template.typ": *
#import "@preview/gantty:0.5.1": gantt
#import "@preview/unify:0.8.1": num,qty,numrange,qtyrange

= Research Questions <chap:rqs>

== Questions and Objectives <sec:rqs>

The main question of this thesis is:

_How to create an LOD3 semantic city model from aerial point clouds using symmetry in the built environment?_

The following subquestions help answer significant aspects of the main question:
- *[RQ1]* _What kinds of symmetry patterns found in buildings can be exploited for building reconstruction?_
  #note[note that breaks in pattern~--- such as terrace extensions or refurbishment carried out in mass housing~--- should also be considered]
- *[RQ2]* _How to detect symmetry patterns in ALS point clouds?_
- *[RQ3]* _How to perform symmetry-based LOD3 city model reconstruction?_
- *[RQ4]* _How to best implement a symmetry-based model in CityJSON/CityGML?_
- *[RQ5]* _How to evaluate the quality of the reconstruction?_


== Scope <sec:scope>

- *Data type:* Reconstruction _only_ from ALS is within scope.
  Sensor fusion (e.g. ALS + image data) or other PC sources are out of scope.
- *Reconstruction:* _Only_ reconstruction of the exterior is within scope.
  Interior reconstruction is out of scope.
  The aim is \~LOD3.1 per #cite(<Biljecki2015>, form: "prose").
- *Building type:* Repeated buildings --- such as terraces or modernist mass housing projects --- are within scope.
  Reconstructing "general", non-repeating buildings is out of scope.
- *Areas of Interest:* The following areas will be considered for reconstruction:
  - *EE*: Väike-Õismäe, Tallinn, for high-rise, modernist mass housing.
  - *NL*: Agnetapark, Delft; Zeeheldenkwartier, The Hague; and parts of Kralingen-Crooswijk or Prins Alexander, Rotterdam for terraced housing.
  - *UK*: Bishopston, Southville, and Totterdown, Bristol; Preston, Brighton; Edinburgh New Town; parts of York; parts of Cambridge; parts of Birmingham; and Willesden, London, also for terraced housing. Including these areas is more of a stretch goal --- the primary focus is on Estonia and the Netherlands.
  Within these locations, areas containing a high number of repeating buildings of just a few types can be identified.
  More complex locations with few repeating buildings (even if the building morphology is otherwise of interest), such as Delft's historic centre,  are out of scope.
- *Encodings:* `CityJSON` is within scope as the more user-friendly option.
  `CityGML` is out of scope.
