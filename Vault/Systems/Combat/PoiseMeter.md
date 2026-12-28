---
tags: ["server", "combat", "module"]
summary: "Accumulate stagger, decay it after a quiet interval and allow one break per recovery window."
aliases: ["Poise Meter"]
---
# PoiseMeter

Accumulate stagger, decay it after a quiet interval and allow one break per recovery window.

Keep a meter per actor. Feed completed, server-validated hits using monotonic combat time. The break result triggers one effect. Separate stagger duration and immunity prevent perpetual stun.

**Dependencies**  [[Guard]]

## Interface

- `M.new(threshold, quiet, decay, stun, shield)`
- `api:read(now)`
- `api:hit(now, weight)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.PoiseMeter)
local p = M.new(100, 1, 10, 0.75, 0.25)
assert(p:hit(0, 60) == "hit")
local state, ratio = p:read(2)
assert(state == "ready" and ratio == 0.5)
local _, a = p:read(3)
assert(a == 0.4 and not p:hit(2.9, 999))
local event, untilTime = p:hit(3, 60)
assert(event == "break" and untilTime == 3.75 and not p:hit(3, 100))
assert(p:read(3.6) == "stunned" and p:read(3.75) == "shielded" and not p:hit(3.8, 100))
assert(p:read(4) == "ready" and not p:hit(4, 0 / 0) and p:hit(4, 100) == "break")
local _, zero = p:read(5)
assert(zero == 0)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[AssistCredit]] · [[BallisticArc]] · [[BossPhases]] · [[ChargeCast]] · [[ComboChain]] · [[Cooldowns]]
