---
tags: ["server", "combat", "module"]
summary: "Track a downed player, an exclusive teammate rescue and the bleed-out deadline."
---
# Revive

Track a downed player, an exclusive teammate rescue and the bleed-out deadline.

Validate proximity, team, line of sight and ongoing movement on the server. Tick even if a rescuer disconnects. A tie at the bleed-out deadline loses.

**Dependencies**  [[Guard]]

## Interface

- `R.down(victim, now, bleed, hold)`
- `rescue:tick(t, valid)`
- `rescue:start(who, t)`
- `rescue:cancel(who)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`clock`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Revive)
local r = M.down(2, 0, 8, 2)
assert(not r:start(2, 0) and r:start(1, 1))
assert(not r:start(3, 1.5))
assert(r:tick(2, false) == "down" and r:start(3, 3))
assert(not r:cancel(1))
local state, who = r:tick(5, true)
assert(state == "revived" and who == 3 and r:tick(12, false) == "revived")
local b = M.down(1, 2, 4, 2)
assert(b:start(3, 4) and b:tick(6, true) == "out")
```

## Related

[[Server modules]] · [[Testing game logic]] · [[AssistCredit]] · [[BallisticArc]] · [[BossPhases]] · [[ChargeCast]] · [[ComboChain]] · [[Cooldowns]]
