#import "../../../shared/theme.typ": *

#let design-patterns() = {
  section-slide(
    "05",
    [Design patterns: two practical boundaries.],
    aside: [Patterns are established responses to recurring design pressure. Use them only when they make change easier to understand and contain.],
  )

  evidence-slide(
    "Strategy",
    [Use Strategy when one job has several interchangeable behaviors.],
    definition-list((
      ([Problem], [Conditionals keep growing as new ways of performing the same job appear.]),
      ([Move], [Give each behavior the same contract and select the needed implementation.]),
      ([Benefit], [A new behavior can be added without expanding the existing workflow.]),
      ([Avoid when], [There is only one stable behavior or a small conditional remains clearer.]),
    )),
    annotations: notes((
      ("Typical pressure", [Payment methods, pricing rules, sorting policies, exporters, and delivery channels.]),
      ("The test", [Are these genuinely different ways to perform the same responsibility?]),
    )),
    source: [https://refactoring.guru/design-patterns/strategy],
  )

  evidence-slide(
    "Adapter",
    [Use Adapter when an external interface does not fit your application.],
    definition-list((
      ([Problem], [A vendor, library, or legacy API exposes types and operations your code should not depend on.]),
      ([Move], [Translate between the application contract and the external interface at the boundary.]),
      ([Benefit], [External details and replacement cost stay local to one integration.]),
      ([Avoid when], [The external API already fits or translation adds no meaningful isolation.]),
    )),
    annotations: notes((
      ("Typical pressure", [Payment gateways, email vendors, storage SDKs, analytics services, and legacy systems.]),
      ("The test", [Would replacing the external system otherwise rewrite business code?]),
    )),
    source: [https://refactoring.guru/design-patterns/adapter],
  )
}
