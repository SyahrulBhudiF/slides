#import "../../../shared/theme.typ": *

#let workflow() = {
  section-slide(
    "01",
    [The workflow: understand before you ask.],
    aside: [A prompt is one action in an engineering loop. The engineer owns scope, decisions, review, and verification.],
  )

  evidence-slide(
    "The actual loop",
    [Work in small, observable cycles.],
    labeled-grid((
      ("01 · Inspect", [Read code, tests, conventions, and the request.]),
      ("02 · Frame", [Define scope, non-goals, constraints, and a check.]),
      ("03 · Plan", [Choose the smallest safe sequence.]),
      ("04 · Change", [Request one bounded implementation.]),
      ("05 · Review", [Read the diff; challenge assumptions.]),
      ("06 · Verify", [Run the changed path and relevant checks.]),
    ), columns: 3),
    annotations: notes((
      ("AI accelerates", [Planning, implementation, and review can be faster.]),
      ("You remain accountable", [Generated code is an input—not proof that the feature is correct.]),
    )),
    source: [https://arxiv.org/abs/2310.06770],
  )

  evidence-slide(
    "Context budgets",
    [More context ≠ smarter AI. Relevant context makes AI more useful.],
    contrast-pair(
      "Weak",
      [“Add notification preferences.”],
      "Useful",
      [“Inspect the current preferences flow. Plan first. Update email opt-in only; do not change the API. Reuse validation. State the test and smoke-check.”],
    ),
    annotations: notes((
      ("More context ≠ smarter AI", [Unfiltered context can bury the important fact, add contradictions, and spend the model’s attention on noise.]),
      ("Use a context budget", [Give the goal, relevant files, constraints, decisions, and acceptance checks—then remove the rest. The model should inspect more only when evidence requires it.]),
    )),
    source: [https://arxiv.org/abs/2307.03172],
  )
}
