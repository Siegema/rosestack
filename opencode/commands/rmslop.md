---
description: Conservatively clean a scoped diff without removing useful rationale or changing behavior.
agent: build
subagent: false
---

This is a local-only cleanup task. Do not commit, push, or open a PR unless the
additional request explicitly asks for that delivery. Inspect project instructions,
Git status, history, branch, and existing user work. Establish a safe task branch
before editing; never discard or stash unrelated changes.

Use the caller's named files, diff, or base when supplied. Otherwise establish the
actual PR base, configured remote default branch, or a verified unambiguous local
trunk from repository evidence. Do not assume `origin/dev`, `main`, or `master`.
If the base is ambiguous or absent, ask for scope before editing. Compare from
the merge base through committed, staged, and unstaged task changes. Inspect
untracked files separately only when clearly part of the task. State the chosen
scope and base before edits; a base ref must exist, not merely look plausible.

Remove only demonstrably redundant or misleading additions in scope: dead code,
unnecessary narration, accidental duplication, or a type escape with a verified
better expression. Follow the surrounding project's conventions. Preserve behavior
and public contracts. "Looks AI-generated" is not evidence of a defect.

Preserve ambiguous rationale, valid constraint comments, legal headers, tooling
directives, intentional negative-test suppressions, and correctness/security
guards. Do not delete a guard or try/catch because it looks defensive. A proposed
behavioral change or broad refactor is separate work; report it rather than
silently implementing it. Do not run automatic comment deletion.

Run relevant checks and inspect the final diff. Leave uncertainty visible. Report
the resolved scope/base, what changed, checks and their actual outcomes, and
anything deliberately preserved or still unverified. No changes is a valid result.

Additional request:
$ARGUMENTS
