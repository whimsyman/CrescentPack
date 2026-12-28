---
tags: ["server", "combat", "module"]
summary: "Track hold-to-charge actions with minimum windup, full power and timeout."
aliases: ["Charge Cast"]
---
# ChargeCast

Track hold-to-charge actions with minimum windup, full power and timeout.

Issue a cast ID on the server at begin. Resolve cooldown, resource spend and hit tests when release succeeds.

**Dependencies**  [[Guard]]

## Interface

- `Cast.begin(s, id, now, minimum, full, timeout)`
- `Cast.release(s, id, t)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`early` · `expired` · `stale`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.ChargeCast)
local s = {}
assert(M.begin(s, "fire", 4, 1, 3, 5) and not M.begin(s, "bad", 5, 1, 3, 5))
assert(not M.release(s, "bad", 6) and M.release(s, "fire", 6) == 0.5)
assert(not M.release(s, "fire", 6))
assert(M.begin(s, "next", 7, 1, 3, 5) and not M.release(s, "next", 13))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[AssistCredit]] · [[BallisticArc]] · [[BossPhases]] · [[ComboChain]] · [[Cooldowns]] · [[Damage]]
