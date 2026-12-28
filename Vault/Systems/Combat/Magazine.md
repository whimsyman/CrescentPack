---
tags: ["server", "combat", "module"]
summary: "Manage a server-owned clip, spare rounds, shot sequence and interruptible reload."
---
# Magazine

Manage a server-owned clip, spare rounds, shot sequence and interruptible reload.

Choose fire interval and capacity from a weapon definition. Give a fresh instance to each equipped weapon and accept the next shot ordinal only after validating the player.

**Dependencies**  [[Guard]]

## Interface

- `Magazine.new(size, spare, interval, reload)`
- `gun:fire(ordinal, now)`
- `gun:reload(now)`
- `gun:cancel(now)`
- `gun:read(now)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`blocked` · `sequence`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Magazine)
local gun = M.new(2, 3, 0.25, 1)
assert(gun:fire(1, 0))
assert(not gun:fire(1, 0.3))
assert(not gun:fire(2, 0.2))
assert(gun:fire(2, 0.25))
assert(not gun:fire(3, 1))
assert(gun:reload(1))
assert(not gun:fire(3, 1.5))
assert(gun:cancel(1.6))
assert(gun:read(2).spare == 3 and gun:read(2).ammo == 0)
assert(gun:reload(2))
assert(gun:fire(3, 3))
assert(gun:read(3).spare == 1 and not gun:read(1))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[AssistCredit]] · [[BallisticArc]] · [[BossPhases]] · [[ChargeCast]] · [[ComboChain]] · [[Cooldowns]]
