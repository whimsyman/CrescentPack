---
tags: ["server", "combat", "module"]
summary: "Resolve one timed melee swing with reach, facing, friendly-fire, obstacle and repeated-contact checks."
aliases: ["Strike Cast"]
---
# StrikeCast

Resolve one timed melee swing with reach, facing, friendly-fire, obstacle and repeated-contact checks.

Supply current server actors with horizontal positions and a server visibility predicate. Use after stamina and cooldown validation. Install accepted target state immediately.

**Dependencies**  [[Damage]] · [[Guard]] · [[HitWindow]]

## Interface

- `Strike.begin(actor, c, now)`
- `api:cancel()`
- `api:hit(attacker, target, time, visible)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`actor` · `blocked` · `contact` · `distance`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.StrikeCast)
local caster = { id = 1, hp = 8, team = "home", fx = 0, fz = -1, x = 0, z = 0 }
local other = { id = 2, hp = 12, x = 1, z = -3, shield = 2 }
local c = { windup = 0.2, active = 0.5, reach = 5, minDot = 0.5, power = 8, limit = 3 }
local ok = function()
	return true
end
local s = M.begin(1, c, 0)
assert(not s:hit(caster, other, 0, ok))
assert(not s:hit(caster, other, 0.3, function()
	return false
end))
caster.fz = 1
assert(not s:hit(caster, other, 0.3, ok))
caster.fz = -1
assert(s:hit(caster, other, 0.4, ok).hp == 6 and not s:hit(caster, other, 0.5, ok))
s:cancel()
other.id = 3
assert(not s:hit(caster, other, 0.6, ok))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[AssistCredit]] · [[BallisticArc]] · [[BossPhases]] · [[ChargeCast]] · [[ComboChain]] · [[Cooldowns]]
