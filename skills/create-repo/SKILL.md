---
name: create-repo
description: Safely bootstrap a demonstrably new local and GitHub repository with an initial push.
---

# Create a new repository

This reusable skill does not switch agents, override read-only permissions, or
grant tool permissions. An explicit request for GitHub repository creation and
an initial push authorizes the full bootstrap below. A generic
request for a new repository alone does not authorize publication. An explicit
local-only or no-publication constraint overrides publication: do not
create a remote or push, and bootstrap locally only when explicitly requested.
Otherwise stop or clarify the intended scope. Obey applicable instructions and
approvals. The coordinating agent retains Git and publication operations and
delegates only the precisely scoped scaffold file edits to a scoped implementation
worker.

## Resolve and preflight

For explicitly requested local-only bootstrap, apply the local preflight and
bootstrap safeguards below, omit GitHub-specific checks and publication, and
report the local outcome. Do not require GitHub credentials or a repository name.

1. Require a local target path and, for publication, a GitHub repository name;
   infer either only when unambiguous from the request, otherwise ask. For
   publication, default the owner to the authenticated GitHub account and
   visibility to private; use public or internal only when explicitly requested.
   Verify Git is available and, for publication, verify `gh` and GitHub
   authentication without printing tokens or inspecting secret stores.
   Verify Git author identity is available without changing configuration; stop
   on missing identity, credentials, permissions, or other prerequisites.
2. Validate the path and GitHub owner/name as data, never with `eval` or
   interpolated shell code. Use safely quoted arguments or argument arrays, reject
   invalid names and option-like values, and resolve an absolute target path. The
   target must not exist; inspect each existing path component and reject symlinks.
   Check the target's existing ancestors for Git repositories or worktrees,
   including `.git` files and directories and Git's repository discovery. Do not
   create inside an existing repository or worktree. If the target is an existing
   repository or worktree, STOP creation: preserve its files, history, and remotes.
   Separately requested changes there use the ordinary feature-branch/PR workflow;
   a missing remote remains a blocker, never a reason to reinitialize. Any other
   existing target also blocks creation; do not overwrite or adopt it.
3. For publication, check the exact GitHub owner/repository target does not already
   exist and that the authenticated account can create it. A not-found result must be distinguishable
   from authentication, permission, network, or other errors; if uncertain, stop.
   Never adopt or overwrite an existing remote repository. Recheck safety if state
   changes; a race or ambiguous result is a blocker, not permission to proceed.

## Bootstrap and publish

4. Create the new directory only after preflight, recheck it is empty and outside
   existing repositories, and initialize Git on `main`. Delegate a minimal
   task-owned `README.md` and `.gitignore` scaffold to the scoped implementation
   worker with exact paths;
   do not create AGENTS.md or tests. Avoid secrets and unrelated content.
5. Stage only the explicit scaffold files. Inspect the staged content and diff for
   secrets and scope before committing the first commit. Honor hooks; if a hook
   fails or alters files, stop and inspect rather than bypassing it. Do not change
   Git configuration to work around identity or hook failures.
6. If publication is authorized and not prohibited, create the new GitHub repository
   and push the first commit using the absolute directory as source, for example
   with separate safely passed arguments:
   `gh repo create OWNER/REPO --private --source <absolute-dir> --remote origin --push`.
   Substitute `--public` or `--internal` only when explicitly requested. Do not
   request a remote README, template, or other initialization. This initial push
   to `main` is the sole default-branch push exception; never force push. Subsequent
   changes use the ordinary feature-branch and PR workflow.
7. If published, verify `gh repo view` identifies the intended repository and visibility, the
   local `origin` URL identifies that same owner/repository, and the remote `main`
   ref equals local HEAD. Report actual outcomes and any unverified detail.

On any partial failure, stop and preserve the directory, files, Git state, remote,
and any created GitHub repository. Report exactly what succeeded, what failed,
and the known local and remote recovery state. Do not delete files or repositories,
overwrite remotes, or blindly retry creation: first establish whether the remote
was created and ask for a separately authorized recovery if needed.
