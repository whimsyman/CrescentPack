---
tags: ["server", "combat", "module"]
summary: "Stack and refresh timed effects with capped stacks, expiry and periodic ticks."
aliases: ["Status Effects"]
---
# StatusEffects

Stack and refresh timed effects with capped stacks, expiry and periodic ticks.

Integrate resulting tick counts into server damage. The expiry boundary is exclusive and no per-effect coroutine is needed.

**Dependencies**  [[Guard]]

## Interface

- `S.add(list, key, now, definition)`
- `S.step(list, now)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.StatusEffects)
local effects = {}
for _ = 1, 3 do
	M.add(effects, "burn", 0, { duration = 4, period = 1, max = 2 })
end
assert(M.step(effects, 2).burn == 4 and not M.step(effects, 2).burn)
assert(M.step(effects, 8).burn == 2 and not effects.burn)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[AssistCredit]] · [[BallisticArc]] · [[BossPhases]] · [[ChargeCast]] · [[ComboChain]] · [[Cooldowns]]
