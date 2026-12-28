---
tags: ["server", "foundation", "module"]
summary: "Send small ordered state patches and request a full snapshot after a missed revision."
aliases: ["Snapshot Stream"]
---
# SnapshotStream

Send small ordered state patches and request a full snapshot after a missed revision.

Use only public scalar values. Track a separate stream per audience so private changes never leak into a broadcast.

**Dependencies**  [[Guard]]

## Interface

- `Stream.diff(before, after, revision)`
- `Stream.apply(current, revision, patch)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`resync`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.SnapshotStream)
local prev = { open = true, lives = 3 }
local p = M.diff(prev, { open = false, stage = 1 }, 0)
local n, r = M.apply(prev, 0, p)
assert(r == 1 and n.open == false and n.stage == 1 and n.lives == nil and prev.lives == 3)
assert(not M.apply(n, r, p))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[ActionRouter]] · [[Cleanup]] · [[FeatureRollout]] · [[Guard]] · [[RateLimit]] · [[WorkBudget]]
