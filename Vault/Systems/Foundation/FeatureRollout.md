---
tags: ["server", "foundation", "module"]
summary: "Assign stable rollout cohorts and preserve explicit include and exclude overrides."
aliases: ["Feature Rollout"]
---
# FeatureRollout

Assign stable rollout cohorts and preserve explicit include and exclude overrides.

Evaluate on the server using a stable integer user ID and a versioned experiment salt. Never rely on this for access control.

**Dependencies**  [[Guard]]

## Interface

- `Flags.bucket(id, key)`
- `Flags.active(id, key, cfg)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.FeatureRollout)
local a = M.bucket(55, "race")
assert(a == M.bucket(55, "race") and a >= 0 and a < 10000)
assert(not M.active(55, "race", { basisPoints = 0 }))
assert(M.active(55, "race", { basisPoints = 10000 }))
assert(not M.active(55, "race", { basisPoints = 10000, off = { [55] = true } }))
local unique = {}
local count = 0
for id = 10000, 10099 do
	local bucket = math.floor(M.bucket(id, "race") / 1000)
	if not unique[bucket] then
		unique[bucket] = true
		count += 1
	end
end
assert(count >= 8)
assert(not M.active(55, "race", { basisPoints = 0, on = { [55] = true }, off = { [55] = true } }))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[ActionRouter]] · [[Cleanup]] · [[Guard]] · [[RateLimit]] · [[SnapshotStream]] · [[WorkBudget]]
