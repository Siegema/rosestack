---
description: Update existing scoped AGENTS.md instructions using Opus.
agent: general
model: opencode/claude-opus-5-5
subagent: false
---

Update the existing repository root AGENTS.md, or the requested AGENTS.md target
within the scope below. If the target is missing, report that rather than creating
or blindly overwriting it. Inspect applicable instructions and relevant repository
files to ground the update; avoid exhaustive discovery. Preserve existing policies
and unrelated content. Include check commands only when supported by repository
evidence; do not invent them.

Before editing, inspect Git status and establish a safe task-specific branch or
reuse a branch already dedicated to this task. If this cannot be done safely,
report the blocker and do not edit. Change only the scoped AGENTS.md file; do not
change implementation, tests, or other files. Run applicable existing checks
without weakening them. Do not stage, commit, push, create a PR, or deploy. Report
the changes, checks and any blockers.

Scope: $ARGUMENTS
