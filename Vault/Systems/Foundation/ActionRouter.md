---
tags: ["server", "foundation", "module"]
summary: "Route a bounded player action through payload checks, a token bucket and a monotonic sequence."
aliases: ["Action Router"]
---
# ActionRouter

Route a bounded player action through payload checks, a token bucket and a monotonic sequence.

Register a fixed handler table on the server. Handlers must validate game state and avoid yielding across commits. Forget disconnected players.

**Dependencies**  [[Guard]] · [[RateLimit]]

## Interface

- `Router.new(routes, capacity, refill)`
- `api:receive(actor, now, packet)`
- `api:leave(actor)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`packet` · `payload` · `sequence` · `slow`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.ActionRouter)
local calls = 0
local routes = {
	jump = {
		keys = { high = true },
		validate = function(p)
			return type(p.high) == "boolean"
		end,
		run = function(_, p)
			calls += 1
			return p.high
		end,
	},
}
local r = M.new(routes, 4, 1)
local a = { name = "jump", sequence = 1, body = { high = true } }
assert(r:receive(17, 0, a) and not r:receive(17, 0, a) and calls == 1)
a.sequence = 2
a.body.extra = 0
assert(not r:receive(17, 0, a))
r:leave(17)
a.sequence = 1
a.body.extra = nil
assert(r:receive(17, 0, a))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Cleanup]] · [[FeatureRollout]] · [[Guard]] · [[RateLimit]] · [[SnapshotStream]] · [[WorkBudget]]
