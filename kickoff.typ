#import "proposal-template.typ": *
#import "@preview/gantty:0.5.1": gantt
#import "@preview/unify:0.8.1": num,qty,numrange,qtyrange


#show: doc => kickoff(
  title: "Symmetry-Based LOD3 Reconstruction of Repeated Buildings",
  author: "Artemi Kurski",
  studentnumber: "6195784",
  supervisor1: "Ken Arroyo Ohori",
  supervisor2: "Ravi Peters",
  // company: "Deltares",
  date: datetime.today(),
  doc,
)


#include "kickoff/010-intro.typ"
#include "kickoff/020-related_work.typ"
#include "kickoff/030-rqs.typ"
#include "kickoff/040-methodology.typ"
#include "kickoff/050-prelim_results.typ"
#include "kickoff/060-planning.typ"
#include "kickoff/070-tools_data.typ"

// appendices
#set heading(numbering: "A.1")
#set figure(numbering: dependent-numbering("A.1"))
#show heading.where(level: 1): set heading(supplement: [Appendix])
#counter(heading).update(0)
#include "kickoff/900-appendix.typ" //-- A

#bibliography("references.bib", style: "chicago-author-date")
