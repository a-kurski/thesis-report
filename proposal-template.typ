//-- Project proposal (kickoff) in the visual style of the thesis.
//-- Takes the same arguments as kickoff-template.typ; the look comes from template.typ,
//-- so changes made there show up here too.
//-- What differs from the thesis:
//--  - chapters start on the next page, recto or verso (the opening is mirrored on a verso)
//--  - pages are counted from the title page, so odd numbers are always on a recto
//--  - pages where a chapter starts have their number at the bottom
#import "template.typ": *

//-- does a chapter (or the contents/bibliography) start on this page? (needs context)
#let chapter-starts-here() = {
  query(heading.where(level: 1)).any(h => h.location().page() == here().page())
}

//-- same as in main.typ: missing references in red instead of a compile error; it also cites
//-- directly, without which the layout doesn't converge once there are many citations
#let bib-keys = (
  read("references.bib")
    .matches(regex("@\\w+\\{\\s*([^,\\s]+)\\s*,"))
    .map(m => m.captures.first())
)
#let possible-missing-ref(it) = {
  if str(it.target) in bib-keys {
    cite(it.target, supplement: if it.supplement == auto { none } else { it.supplement })
  } else if it.element != none {
    it
  } else {
    text(fill: red)[\<Target not found: #emph(str(it.target))\>]
  }
}

//-- chapter opening: title | number on a recto, number | title on a verso,
//-- so that the number is always in the outer margin (geometry copied from main-matter)
#let chapter-opening(it) = {
  set par(justify: false)
  let title = text(size: 1.8em, it.body)
  let number = text(
    size: 6em,
    weight: "semibold",
    style: "italic",
    fill: luma(25%),
    counter(heading).display(),
  )
  let bar = move(dy: 3mm, line(stroke: 0.9pt, start: (0mm, 20mm), end: (0mm, -50mm)))
  let number-width = 30mm
  block(
    width: 100%,
    below: 2em,
    if calc.odd(here().page()) {
      grid(
        columns: (100%, 5mm, number-width),
        align: (right, center, left),
        place(bottom + right, title), bar, place(bottom + left, number),
      )
    } else {
      pad(left: -(number-width + 5mm), grid(
        columns: (number-width, 5mm, 1fr),
        align: (right, center, left),
        place(bottom + right, number), bar, place(bottom + left, title),
      ))
    },
  )
}

#let title-page(title, author, email, studentnumber, supervisors, date) = {
  let sans-font = ("Libertinus Sans",
    // "TeX Gyre Heros", "Source Sans Pro", "Calibri"
    ) //-- as in template.typ
  set page(numbering: none)
  set align(center)
  set par(justify: false)
  set text(hyphenate: false)
  v(5cm)
  text(font: sans-font, size: 20pt, weight: "bold", title)
  v(2mm)
  text(font: sans-font, size: 14pt)[Project proposal (Kickoff) \ GEO2022]
  v(5mm)
  text(1.2em, author)
  for detail in (email, studentnumber) {
    if detail != none { linebreak() + detail }
  }
  v(1.5cm)
  grid(
    columns: 2,
    align: left,
    inset: 5pt,
    ..supervisors
      .filter(((role, name)) => name != none)
      .map(((role, name)) => (emph(role), name))
      .flatten(),
  )
  if date != none {
    v(1cm)
    if type(date) == datetime {
      date.display("[day padding:none] [month repr:long] [year]")
    } else { date }
  }
}

#let kickoff(
  title: none,
  author: none,
  email: none, //-- anything left as none is not printed
  studentnumber: none,
  supervisor1: none,
  supervisor2: none,
  company: none,
  date: datetime.today(),
  toc: false, //-- true adds a table of contents after the title page
  margins: (:), //-- same as for main-matter in template.typ
  body,
) = {
  //-- title: none skips the title page of the thesis
  show: tbtemplate.with(title: none, authors: author, date: date)
  set document(title: title)

  title-page(
    title, author, email, studentnumber,
    (
      ("Responsible supervisor", supervisor1),
      ("Second supervisor", supervisor2),
      ("Company supervisor", company),
    ),
    date,
  )

  show: main-matter.with(margins: margins)

  //-- keep the thesis header, except where a chapter starts
  context {
    let thesis-header = page.header
    set page(
      header: context if not chapter-starts-here() { thesis-header },
      footer: context if chapter-starts-here() { align(center, counter(page).display()) },
    )
    //-- main-matter restarts at 1; count from the title page instead
    context counter(page).update(here().page())

    //-- returning something other than `it` replaces the recto-only rules in template.typ
    show heading.where(level: 1): it => {
      counter(figure.where(kind: image)).update(0)
      counter(figure.where(kind: table)).update(0)
      pagebreak(weak: true)
      if it.numbering != none {
        context chapter-opening(it)
      } else {
        //-- contents, bibliography
        set par(justify: false)
        block(below: 2em, text(size: 18pt, hyphenate: false, it.body))
      }
    }
    show bibliography: set block(width: 100%)
    show ref: possible-missing-ref

    if toc {
      show outline.entry.where(level: 1): it => {
        show repeat: none
        v(22pt, weak: true)
        strong(it)
      }
      outline(depth: 2, indent: auto)
    }
    body
  }
}
