---
tags: ["server", "combat", "module"]
summary: "Deduplicate hit targets inside a server-timed melee or area attack."
aliases: ["Hit Window"]
---
# HitWindow

Deduplicate hit targets inside a server-timed melee or area attack.

Create a window after combat validation. Feed confirmed overlaps from server geometry and cap targets per swing.

**Dependencies**  [[Guard]]

## Interface

- `Window.new(opens, closes, limit)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.HitWindow)
local admit = M.new(1, 2, 2)
assert(not admit("a", 0.9) and admit("a", 1) and not admit("a", 1.1))
assert(admit("b", 1.45) and not admit("c", 1.5) and not admit("d", 3))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[StrikeCast]] · [[AssistCredit]] · [[BallisticArc]] · [[BossPhases]] · [[ChargeCast]] · [[ComboChain]]
