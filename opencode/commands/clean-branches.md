---
description: Prune remote refs and force-delete local branches whose upstream is gone
agent: build
subagent: false
---

Run this exact command once in the active repository using the shell tool, then
briefly report its result. No preview, merge checks, delegation, or extra cleanup.
Normal tool permission checks still apply. Do not commit or push.

```sh
git fetch --prune && git branch -vv | awk '/: gone]/{print $1}' | xargs -r git branch -D
```

This force-deletes local branches with missing upstreams, even if not merged.
