#import "../../../shared/theme.typ": *


#let evidence() = {
  evidence-slide(
    "A ranked distribution",
    [Show the shape of the evidence, not merely a headline number.],
    ranked-bars((
      ([Primary signal], 82),
      ([Secondary signal], 57),
      ([Tertiary signal], 31),
      ([Residual signal], 14),
    )),
    annotations: [
      #kicker("Annotation rail")
      Define the metric, unit, and denominator. Explain a surprising value at the point where the audience needs it.

      #v(0.35cm)
      #kicker("Design rule")
      Prefer direct labels, common scales, and visible sources over decorative chart furniture.
    ],
    source: [Illustrative values only — replace before presenting.],
  )
}
