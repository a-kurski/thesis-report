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

== Reconstruction Methods

The past two decades saw a large number of attempts at automatic reconstruction of building geometry --- the earliest example I could find comes from 2001 and represents a semi-manual approach based on roof plane detection for a single building @Vosselman2001.
In the early 2010s, the first algorithms for city reconstruction start appearing.
#cite(<Romanengo2026>, form: "prose") and #cite(<Krishnakumar2026>, form: "prose") have recently conducted reviews of these algorithms.
#cite(<Wang2018>, form: "prose") present an earlier review describing algorithms for reconstructing different kinds of urban objects, not just buildings: trees, vegetation, power lines etc.

Both #cite(<Romanengo2026>, form: "author") and #cite(<Krishnakumar2026>, form: "author") identify a generic city model reconstruction pipeline: it consists of acquistion, preprocessing, classification, segmentation, and finally geometry reconstruction.

+ During *acquisition*, the reality is captured such that it can be used for the later stages of the reconstruction pipeline.
  The two common acquisition methods are photogrammetry and lidar.
    - photogrammetry
    - lidar
  Additionally, several methods rely on non-point-cloud datasets --- most commonly, building footprints represented as vector data #cite(<Romanengo2026>, supplement: [p.4]) and sometimes, aerial or street view imagery #cite(<Romanengo2026>, supplement: [p.16]).
+ *Preprocessing.*
+ *Classification.*
+ *Segmentation.*
+ *Geometry Reconstruction.*


== Pattern Recognition

== Mass Housing

The term _mass housing_ is conventionally used to describe a government- or company-led large housing developments meant to house a large number of people, often with the aim of improving their living conditions @Glendinning2021 @Urban2012.
While this definition accurately describes the social aspect of mass housing, it does not describe the morphological similarities often found among these projects. #note[TODO: ask about writing style]
The traits of mass housing suggested by #citet(<Kwofie2014>) appear more relevant within the context of this thesis:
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
