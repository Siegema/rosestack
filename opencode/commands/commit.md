---
description: Review and commit intended changes locally; push only when explicitly requested.
agent: build
subagent: false
---

This is a local-only commit task, not a request to implement, clean up, or open a
PR. Use the current model. Inspect project instructions, status, the current
branch, staged and unstaged diffs, and relevant checks using normal tools.

Do not commit on the default branch. Establish a safe task branch before staging
or committing if needed. Never stash, discard, rewrite, or automatically fix
conflicts. Stop and report conflicts or an unsafe branch transition.

Respect an existing staged selection; do not add unstaged or untracked files to
it. If nothing is staged, stage only changes clearly belonging to the agreed
task. Ask when ownership or scope is ambiguous. Review staged content for secrets,
scope, and correctness. Run the relevant existing checks; do not change files or
weaken checks to manufacture a pass. Do not create an empty commit.

Use `type(scope): summary` with `feat`, `fix`, `docs`, `chore`, `refactor`, or
`test`, unless the repository requires another convention. Scope is optional.
Explain the concrete user-facing purpose, not a generic "workflow improvement".
Honor hooks. If a hook changes files, inspect and verify them; never stage
unrelated hook output or bypass the hook.

Default to committing locally. Push only when the additional request explicitly
asks to push, after checks pass and the destination/task branch are established.
Do not infer push permission from the presence of a remote or prior discussion
of a possible push. Never force-push, merge, deploy, or change Git configuration.
Before publishing this global config repository, review its full history for
sensitive content. Missing remotes or permissions are blockers, not permission
to invent a destination. Leave unrelated work untouched.

Report the commit hash, scope, check results, and whether a push was requested,
performed, or blocked. Do not claim publication or a PR without evidence.

Additional request:
$ARGUMENTS
