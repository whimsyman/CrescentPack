---
tags: ["server", "combat", "module"]
summary: "Resolve a single directional parry with startup, an active window and recovery."
---
# Parry

Resolve a single directional parry with startup, an active window and recovery.

The server samples the defender facing vector and attack origin. Consume only a valid incoming hit and send a cosmetic confirmation to both players.

**Dependencies**  [[Guard]]

## Interface

- `P.new(startup, active, recovery, arc)`
- `parry:begin(now)`
- `parry:intercept(now, faceX, faceZ, fromX, fromZ)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Parry)
local p = M.new(0.25, 0.5, 0.75, 90)
assert(p:begin(1))
assert(not p:begin(1.2))
assert(not p:intercept(1.1, 0, 1, 0, 3))
assert(not p:intercept(1.25, 0, 1, 0, -3))
assert(p:intercept(1.3, 0, 1, 1, 2))
assert(not p:intercept(1.4, 0, 1, 1, 2))
assert(p:begin(2.5))
assert(not p:intercept(3.25, 0, 1, 0, 1))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[AssistCredit]] · [[BallisticArc]] · [[BossPhases]] · [[ChargeCast]] · [[ComboChain]] · [[Cooldowns]]
