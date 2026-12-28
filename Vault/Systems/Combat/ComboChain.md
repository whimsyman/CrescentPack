---
tags: ["server", "combat", "module"]
summary: "Validate attack sequences and apply buffered follow-up windows and recovery."
aliases: ["Combo Chain"]
---
# ComboChain

Validate attack sequences and apply buffered follow-up windows and recovery.

Advance only for accepted server actions. Store one chain state per character and clear on respawn.

**Dependencies**  [[Guard]]

## Interface

- `Combo.hit(state, steps, action, now)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.ComboChain)
local a, b =
	{},
	{ { id = "jab", recovery = 1, window = 1, power = 2 }, { id = "finish", recovery = 2, window = 2, power = 5 } }
assert(M.hit(a, b, "jab", 1) == 1 and not M.hit(a, b, "finish", 1.5))
assert(M.hit(a, b, "finish", 2) == 2 and M.hit(a, b, "jab", 7) == 1)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[AssistCredit]] · [[BallisticArc]] · [[BossPhases]] · [[ChargeCast]] · [[Cooldowns]] · [[Damage]]
