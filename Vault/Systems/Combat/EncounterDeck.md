---
tags: ["server", "combat", "module"]
summary: "Spend a threat budget on weighted enemy groups while respecting per-type caps."
aliases: ["Encounter Deck"]
---
# EncounterDeck

Spend a threat budget on weighted enemy groups while respecting per-type caps.

Use trusted templates with positive costs. Reserve spawn points first and resolve each returned ID to a server prefab.

**Dependencies**  [[Guard]]

## Interface

- `Encounter.roll(defs, budget, maxUnits, random)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.EncounterDeck)
local defs = { { id = "boss", cost = 5, weight = 10, cap = 1 }, { id = "imp", cost = 2, weight = 1 } }
local wave, r = M.roll(defs, 12, 40, function()
	return 1
end)
assert(#wave == 4 and r == 1 and wave[1] == "boss" and wave[2] == "imp")
assert(#M.roll(defs, 1, 8, function()
	return 1
end) == 0)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[AssistCredit]] · [[BallisticArc]] · [[BossPhases]] · [[ChargeCast]] · [[ComboChain]] · [[Cooldowns]]
