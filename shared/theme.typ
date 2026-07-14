#import "@preview/polylux:0.4.0": slide

// Tufte: evidence dominates; annotation, sources, and definitions live in a rail.

#let paper = rgb("FAF7FF")
#let ink = rgb("4C3B69")
#let muted-ink = rgb("887B9D")
#let rose = rgb("B59AE6")
#let rose-deep = rgb("73559F")
#let rose-pale = rgb("EAE1FA")
#let hairline = rgb("DDD1F2")
#let white = rgb("FFFFFF")

#let kicker(label) = text(
  fill: rose-deep,
  size: 9pt,
  weight: "bold",
  tracking: 0.13em,
)[#upper(label)]

#let labeled(label, body) = stack(
  spacing: 0.22cm,
  kicker(label),
  body,
)

#let notes(items) = stack(
  spacing: 0.52cm,
  ..items.map(item => labeled(item.at(0), item.at(1))),
)

#let labeled-grid(items, columns: 2, text-size: 14pt) = {
  set text(size: text-size)
  grid(
    columns: columns,
    column-gutter: 0.9cm,
    row-gutter: 1.5cm,
    ..items.map(item => labeled(item.at(0), item.at(1))),
  )
}

#let definition-list(items, label-width: 2.8cm, text-size: 12.5pt) = {
  set text(size: text-size)
  stack(
    spacing: 0cm,
    ..items.map(item => block(
      inset: (y: 0.22cm),
      stroke: (bottom: 0.55pt + hairline),
    )[
      #grid(
        columns: (label-width, 1fr),
        column-gutter: 0.75cm,
        align: top,
        [#text(weight: "bold", fill: rose-deep)[#item.at(0)]],
        [#item.at(1)],
      )
    ]),
  )
}

#let contrast-pair(first-label, first, second-label, second) = stack(spacing: 0.34cm)[
  #labeled(first-label, first)
  #line(length: 100%, stroke: (paint: rose, thickness: 1.25pt))
  #labeled(second-label, second)
]

#let prompt-block(body) = block(
  width: 100%,
  inset: (left: 0.5cm, right: 0.2cm),
  stroke: (left: 1.25pt + rose),
)[
  #set text(size: 12pt, fill: ink)
  #set par(leading: 1.42em)
  #body
]

#let code-sample(label, code) = block(
  width: 100%,
  breakable: false,
  inset: (left: 0.45cm, y: 0.1cm),
  stroke: (left: 1.25pt + rose),
)[
  #kicker(label)
  #v(0.12cm)
  #set text(size: 9.5pt)
  #raw(code, block: true, lang: "typescript")
]

#let flow(items) = grid(
  columns: items.len() * 2 - 1,
  column-gutter: 0.18cm,
  align: horizon,
  ..items.enumerate().map(pair => {
    let index = pair.at(0)
    let item = pair.at(1)
    if index == 0 { (item,) } else { ([#text(fill: rose-deep)[→]], item) }
  }).flatten(),
)

#let source-line(source) = text(size: 7.5pt, fill: muted-ink)[Source · #source]

#let rule(width: 2.8cm) = line(
  length: width,
  stroke: (paint: rose, thickness: 1.25pt),
)

#let rail(body) = block(
  width: 4.4cm,
  inset: (left: 0.4cm),
  stroke: (left: 0.8pt + hairline),
)[
  #set par(leading: 1.3em)
  #text(size: 10.5pt, fill: muted-ink)[#body]
]

#let slide-number() = context align(right + bottom)[
  #v(-0.22cm)
  #text(size: 8.5pt, fill: muted-ink)[#counter(page).display("01")]
]

#let base(body) = {
  set page(
    paper: "presentation-16-9",
    fill: paper,
    margin: (left: 1.25cm, right: 1.15cm, top: 0.9cm, bottom: 1.15cm),
    footer: slide-number(),
  )
  set text(font: "Libertinus Serif", size: 18pt, fill: ink, lang: "en")
  set par(leading: 1.22em)
  set heading(numbering: none)
  body
}

#let title-slide(title, subtitle: none, author: none, date: none) = slide[
  #set align(left + horizon)
  #grid(
    columns: (1fr, 3.7cm),
    column-gutter: 1.05cm,
    [
      #stack(spacing: 0.32cm)[
        #kicker("Evidence, not ornament")
        #set par(leading: 0.98em)
        #text(size: 39pt, weight: "bold")[#title]
        #rule(width: 3.1cm)
        #if subtitle != none [#text(size: 16pt, fill: muted-ink)[#subtitle]]
        #v(0.75cm)
        #if author != none [#text(size: 11pt, fill: rose-deep)[#author]]
        #if date != none [#text(size: 10pt, fill: muted-ink)[#date]]
      ]
    ],
  )
]

#let section-slide(number, title, aside: none) = slide[
  #set align(left + horizon)
  #grid(
    columns: (1fr, 3.7cm),
    column-gutter: 1.05cm,
    [
      #stack(spacing: 0.28cm)[
        #kicker("Section " + number)
        #set par(leading: 1em)
        #text(size: 36pt, weight: "bold")[#title]
        #rule(width: 2.6cm)
      ]
    ],
    [#if aside != none [#align(bottom)[#rail(aside)]]],
  )
]

#let evidence-slide(label, claim, display, annotations: none, source: none) = slide[
  #set align(left + horizon)
  #stack(spacing: 0.32cm)[
    #kicker(label)
    #grid(
      columns: (1fr, 4.4cm),
      column-gutter: 0.85cm,
      [
        #stack(spacing: 0.28cm)[
          #set par(leading: 1.02em)
          #text(size: 27pt, weight: "bold")[#claim]
          #rule(width: 1.8cm)
          #v(0.05cm)
          #display
          #if source != none [#v(0.08cm)#source-line(source)]
        ]
      ],
      [#if annotations != none [#align(top)[#rail(annotations)]]],
    )
  ]
]

#let comparison(left-label, left-value, right-label, right-value, note: none) = [
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.8cm,
    [
      #kicker(left-label)
      #text(size: 45pt, weight: "bold", fill: rose-deep)[#left-value]
      #rule(width: 100%)
    ],
    [
      #kicker(right-label)
      #text(size: 45pt, weight: "bold")[#right-value]
      #rule(width: 100%)
    ],
  )
  #if note != none [#v(0.25cm)#text(size: 12pt, fill: muted-ink)[#note]]
]

#let ranked-bars(items) = {
  let max-value = calc.max(..items.map(item => item.at(1)))
  stack(spacing: 0.28cm, ..items.map(item => [
    #grid(
      columns: (2.2cm, 1fr, 0.85cm),
      column-gutter: 0.25cm,
      align: (left + horizon, left + horizon, right + horizon),
      text(size: 11pt)[#item.at(0)],
      line(
        length: 100% * item.at(1) / max-value,
        stroke: (paint: rose, thickness: 5.5pt),
      ),
      text(size: 11pt, weight: "bold")[#item.at(1)],
    )
  ]))
}

#let close-slide(title, contact: none) = slide[
  #set align(left + horizon)
  #grid(
    columns: (1fr, 3.7cm),
    column-gutter: 1.05cm,
    [
      #stack(spacing: 0.35cm)[
        #kicker("Discussion")
        #set par(leading: 1em)
        #text(size: 39pt, weight: "bold")[#title]
        #rule(width: 3.1cm)
        #if contact != none [#text(size: 13pt, fill: muted-ink)[#contact]]
      ]
    ],
    [#align(bottom)[#rail[Bring the questions back to the evidence: what is observed, compared, and still uncertain?]]],
  )
]
