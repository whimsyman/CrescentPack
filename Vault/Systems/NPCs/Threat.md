---
tags: ["server", "npcs", "module"]
summary: "Decay enemy aggro, remove unreachable targets and apply target-switch hysteresis."
---
# Threat

Decay enemy aggro, remove unreachable targets and apply target-switch hysteresis.

Supply an eligibility predicate from the server. Avoid switching mid-swing and clear defeated targets.

**Dependencies**  [[Guard]]

## Interface

- `Threat.new(halfLife, margin)`
- `api:add(user, amount, t)`
- `api:target(t, eligible)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Threat)
local r = M.new(10, 0.2)
local function ok()
	return true
end
assert(r:add(7, 10, 0) and r:target(0, ok) == 7)
r:add(9, 11, 0)
assert(r:target(0, ok) == 7 and r:target(0, function(user)
	return user ~= 7
end) == 9)
assert(not r:target(200, ok))
```

## Related

[[Server modules]] · [[Testing game logic]]
