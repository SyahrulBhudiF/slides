#import "../../../shared/theme.typ": *


#let argument() = {
  section-slide(
    "01",
    [State the argument, then show the proof.],
    aside: [A section divider is brief. Evidence slides, rather than opening slides, carry the information density.],
  )

  evidence-slide(
    "A comparison, directly labelled",
    [The decision becomes visible when the alternatives share a scale.],
    comparison(
      [Earlier process], [3 steps],
      [Revised process], [1 step],
      note: [Replace illustrative quantities with real, comparable measures.],
    ),
    annotations: [
      #kicker("How to read this")
      Direct labels avoid a detached legend. Keep the comparison close to the claim and describe the measurement unit here.

      #v(0.35cm)
      #kicker("Qualification")
      State the relevant scope, cohort, or exception rather than hiding it in speaker notes.
    ],
    source: [Add the data owner, date, and method with the final materials.],
  )
}
