#import "../../../shared/theme.typ": *

#let harness() = {
  section-slide(
    "02",
    [An AI harness is a controlled work environment.],
    aside: [It supplies context, tools, rules, and feedback so the AI can operate on repository evidence—not guess from a chat alone.],
  )

  evidence-slide(
    "Model + harness + engineer",
    [A harness makes AI work observable and bounded.],
    labeled-grid((
      ("Context", [Files, project conventions, requirements, and decisions.]),
      ("Tools", [Read, search, edit, run targeted checks, and inspect a browser.]),
      ("Guardrails", [Scoped access, repository rules, plan approval, and no destructive guessing.]),
      ("Feedback", [Compiler output, tests, runtime behavior, diff review, and human judgment.]),
    ), text-size: 16pt),
    annotations: notes((
      ("Simple definition", [An AI harness is the operating environment that gives a model information and safe actions for a specific job.]),
      ("Why it matters", [Without context and feedback, the model guesses. With them, it can inspect, act, and correct from evidence.]),
    )),
    source: [https://github.com/oh-my-pi/oh-my-pi/blob/main/docs/skills.md],
  )

  evidence-slide(
    "Skills: reusable methods",
    [A skill tells the agent how to approach a class of work.],
    contrast-pair(
      "What it is",
      [Focused, on-demand instructions for a capability—planning, design, review, or a domain-specific process.],
      "What it is not",
      [Not a magic command. Skills improve method; they do not replace inspection, judgment, or verification.],
    ),
    annotations: notes((
      ("Examples", [`plannotator` supports plan review/approval. `grill-with-docs` sharpens a plan against terminology and decisions.]),
      ("Use deliberately", [Read the matching skill before work. Do not add process when a local, understood edit is enough.]),
    )),
    source: [https://github.com/oh-my-pi/oh-my-pi/blob/main/docs/skills.md],
  )
}
