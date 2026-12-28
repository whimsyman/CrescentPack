---
tags: ["server", "commerce", "module"]
summary: "Guard paid randomized items and paid-item trades with per-player policy results."
---
# Policy

Guard paid randomized items and paid-item trades with per-player policy results.

Pass PolicyService and the actual Player. Refresh at join and recheck before purchases. Offer a nonrandom alternative on any failure.

**Dependencies**  Standalone

## Interface

- `Policy.read(service, player)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Policy)
local mock = {
	GetPolicyInfoForPlayerAsync = function()
		return { ArePaidRandomItemsRestricted = false }
	end,
}
assert(M.read(mock, {}).random and not M.read(mock, {}).trade)
assert(not M.read({}, {}).random)
mock.GetPolicyInfoForPlayerAsync = function()
	return { ArePaidRandomItemsRestricted = true, IsPaidItemTradingAllowed = true }
end
assert(not M.read(mock, {}).random and M.read(mock, {}).trade)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[EggHatch]]
