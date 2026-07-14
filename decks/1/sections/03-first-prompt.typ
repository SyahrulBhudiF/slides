#import "../../../shared/theme.typ": *

#let first-prompt() = {
  section-slide(
    "03",
    [First prompt: learn the system, then plan.],
    aside: [The first prompt reduces uncertainty. A plan exposes assumptions before code makes them expensive.],
  )

  evidence-slide(
    "A usable first prompt",
    [Request evidence and a plan before a patch.],
    prompt-block[
      #labeled("Prompt", [
        I need to add #text(weight: "bold", fill: rose-deep)[[feature]]. Inspect relevant code and local conventions. Do not edit yet.

        #text(weight: "bold", fill: rose-deep)[Return]
        1. Current flow and relevant files or symbols.
        2. Constraints, risks, and unanswered questions.
        3. The smallest implementation plan.
        4. Verification for the changed behavior.

        #text(fill: muted-ink)[Respect repository instructions. Keep scope limited to] #text(weight: "bold", fill: rose-deep)[[non-goals]].
      ])
    ],
    annotations: notes((
      ("Why it works", [Evidence precedes solution; the no-edit boundary avoids premature patches; verification is required from the start.]),
      ("Then decide", [Review and correct the plan. Only then request the bounded implementation.]),
    )),
    source: [https://www.anthropic.com/engineering/building-effective-agents],
  )

  evidence-slide(
    "Match the capability to uncertainty",
    [Use the lightest tool that makes the decision safe.],
    definition-list((
      ([Plan], [Multi-file feature or material design choices: expose sequence, scope, and checks.]),
      ([Plannotator], [A plan needs review, annotation, or explicit approval before implementation.]),
      ([Subagent], [Independent research or review slices: provide target, constraints, and acceptance criteria.]),
      ([Grill + docs], [Clarify terms, business rules, or irreversible trade-offs—one question at a time.]),
      ([Direct edit], [Small, understood, easily verified local change: do not manufacture ceremony.]),
    )),
    annotations: notes((
      ("Subagents", [They do not share your chat history. Assign an explicit contract; parallelize only independent work.]),
      ("Grill with docs", [It is not a first-prompt shortcut. It is a structured conversation after a real plan needs domain clarification.]),
    )),
    source: [https://github.com/oh-my-pi/oh-my-pi/blob/main/docs/task-agent-discovery.md],
  )

  evidence-slide(
    "The operating model",
    [Use AI to shorten feedback loops—not skip them.],
    [
      #set text(size: 17pt)
      #text(size: 24pt, weight: "bold", fill: rose-deep)[Inspect → Frame → Plan]
      #v(0.15cm)
      #text(size: 24pt, weight: "bold")[Implement → Review → Verify]
      #v(0.3cm)
      #text(size: 16pt, fill: muted-ink)[If new evidence changes the decision, return to the earlier step.]
    ],
    annotations: notes((
      ("Intern habit", [Start small, ask for explanations, compare output with the repository, and keep every verification command meaningful.]),
      ("Ownership", [You approve the plan. You read the diff. You decide whether behavior is correct.]),
    )),
    source: [https://arxiv.org/abs/2310.06770],
  )
}
