---
tags: ["server", "foundation", "module"]
summary: "Release connections, objects and callbacks in reverse order with idempotent teardown."
---
# Cleanup

Release connections, objects and callbacks in reverse order with idempotent teardown.

Create a fresh cleanup group for each character or round. Disposing an old group twice has no side effects.

**Dependencies**  Standalone

## Interface

- `Cleanup.new()`
- `group:add(item)`
- `group:destroy()`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Cleanup)
local group = M.new()
local order = {}
group:add(function()
	table.insert(order, 1)
end)
group:add(function()
	error("dead")
end)
group:add({
	Destroy = function()
		table.insert(order, 2)
	end,
})
assert(#group:destroy() == 1 and order[1] == 2 and #group:destroy() == 0)
group:add(function()
	table.insert(order, 3)
end)
assert(order[3] == 3)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[ActionRouter]] · [[FeatureRollout]] · [[Guard]] · [[RateLimit]] · [[SnapshotStream]] · [[WorkBudget]]
