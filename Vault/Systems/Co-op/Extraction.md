---
tags: ["server", "co-op", "module"]
summary: "Validate a timed evacuation, reset on interruption and reject stale completion attempts."
---
# Extraction

Validate a timed evacuation, reset on interruption and reject stale completion attempts.

Make one gate per round. Start with an authenticated user ID. Feed trusted proximity, survival and contention checks each sample. Capture cargo and pay exactly once when the call returns escaped. Retain completed IDs to the end of the round.

**Dependencies**  [[Guard]]

## Interface

- `M.new(duration, gap, limit)`
- `api:begin(user, now)`
- `api:sample(user, ticket, now, inZone, alive, contested)`
- `api:leave(user)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Extraction)
local gate = M.new(1, 0.5, 2)
local t = gate:begin(44, 0)
assert(t and not gate:begin(44, 1))
assert(gate:sample(44, t, 0, true, true, false) == "holding")
assert(gate:sample(44, t, 0.5, true, true, true) == "blocked")
assert(gate:sample(44, t, 1, false, true, false) == "aborted")
local nextTicket = gate:begin(44, 1)
assert(nextTicket ~= t and not gate:sample(44, t, 1, true, true, false))
local function tick(n)
	return gate:sample(44, nextTicket, n, true, true, false)
end
assert(tick(1) == "holding" and tick(1.5) == "holding")
assert(tick(2.25) == "holding" and tick(2.75) == "holding")
assert(not tick(1) and tick(3.25) == "escaped" and not tick(3.25))
assert(not gate:leave(44) and not gate:begin(44, 10))
assert(gate:begin(8, 0) and not gate:begin(9, 0) and gate:leave(8) and gate:begin(9, 0))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[PlateCrew]]
