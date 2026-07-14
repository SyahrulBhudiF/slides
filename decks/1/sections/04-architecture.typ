#import "../../../shared/theme.typ": *

#let architecture() = {
  section-slide(
    "04",
    [Architecture keeps change local.],
    aside: [Good structure limits what must be understood and changed. More files, layers, and abstractions are not improvements by themselves.],
  )

  evidence-slide(
    "Architecture manages change",
    [Architecture is about boundaries—not folder names.],
    labeled-grid((
      ("Boundary", [Defines what one part may know about another.]),
      ("Dependency", [Shows which decisions rely on which other decisions.]),
      ("Local change", [A requirement should affect the smallest meaningful area.]),
      ("Proof", [The dependency graph in code must match the diagram.]),
    )),
    annotations: notes((
      ("The test", [When one decision changes, how much unrelated code must move with it?]),
      ("The goal", [Reduce the scope of attention without hiding the path of execution.]),
    )),
    source: [https://john.cs.olemiss.edu/~hcc/csci555/notes/localcopy/Parnas_Criteria_Decomposing.pdf],
  )

  evidence-slide(
    "Useful layers",
    [Separate responsibilities that change for different reasons.],
    definition-list((
      ([Presentation], [Translate HTTP, UI, or CLI input and output.]),
      ([Domain], [Express business rules and decisions.]),
      ([Infrastructure], [Talk to databases, files, vendors, and external services.]),
    )),
    annotations: notes((
      ("Logical, not physical", [These are code responsibilities. They do not require separate servers or deployments.]),
      ("Dependency", [Technology should serve the policy; policy should not be shaped around a framework.]),
    )),
    source: [https://martinfowler.com/bliki/PresentationDomainDataLayering.html],
  )

  evidence-slide(
    "Complexity has a price",
    [More pieces ≠ better architecture.],
    contrast-pair(
      "Useful boundary",
      [Makes code easier to read, keeps change local, or supports independent growth.],
      "Empty ceremony",
      [Adds files, interfaces, and call hops while every layer merely forwards the same data.],
    ),
    annotations: notes((
      ("Ask why", [What decision does this boundary protect? What becomes easier to change or understand?]),
      ("Delete it when", [The abstraction adds navigation cost but no meaningful separation.]),
    )),
    source: [https://martinfowler.com/bliki/LayeringPrinciples.html],
  )

  evidence-slide(
    "Organize for discovery",
    [Keep a feature together; layer inside it only when needed.],
    contrast-pair(
      "Scattered by technology",
      [`controllers/` · `services/` · `repositories/`],
      "Grouped by capability",
      [`preferences/` → presentation · domain · infrastructure],
    ),
    annotations: notes((
      ("Why", [A feature should be discoverable without searching the whole repository.]),
      ("Scale", [Top-level domain boundaries reduce accidental coupling as the codebase grows.]),
    )),
    source: [https://martinfowler.com/bliki/PresentationDomainDataLayering.html],
  )

  evidence-slide(
    "One change through the system",
    [Update an email preference without mixing responsibilities.],
    definition-list((
      ([HTTP handler], [Parse input, authenticate, and translate the response.]),
      ([Use case], [Coordinate the update and its application policy.]),
      ([Domain], [Enforce the preference rules and invariants.]),
      ([Repository adapter], [Persist the result using the chosen database.]),
    )),
    annotations: notes((
      ("Direction", [HTTP → use case → domain. Infrastructure implements the persistence contract.]),
      ("Smell", [If the handler decides policy and writes SQL, unrelated reasons to change are coupled.]),
    )),
    source: [https://alistair.cockburn.us/hexagonal-architecture],
  )
}
