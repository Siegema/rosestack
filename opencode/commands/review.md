---
description: Run a scoped non-editing review in the background; include intent and constraints in the request.
agent: reviewer
subagent: true
---

Review only the scope below. This is a fresh child session, not a copy of the
parent conversation. Use supplied intent, constraints, base/head, and acceptance
criteria; ask for missing material intent rather than inventing it. The user's
explicit /review invocation requests this one child review, not further delegation.

Inspect project instructions and the relevant files. If a diff/base is not supplied, establish
the actual PR base, configured remote default, or a verified unambiguous local
trunk from repository evidence. Never assume a ref exists. If the scope remains
ambiguous, report the missing scope instead of reviewing an arbitrary diff.
Cover the merge-base-to-head patch plus scoped staged/unstaged changes, and
clearly related untracked files separately. State what you actually reviewed.

Do not edit, commit, publish, mutate external systems, or launch children. Shell
checks remain approval-controlled; tests that write artifacts need an isolated
location. Prefer the supplied evidence when shell cannot run, and mark missing
checks unverified. Report concrete findings with severity, file/line, impact,
evidence, and confidence. Separate reproduced defects, evidence-backed risks, and
hypotheses. Include coverage gaps and check results. No findings is valid.
Separate-session review is not necessarily a different model family.

Scope, intended behavior, and constraints:
$ARGUMENTS
