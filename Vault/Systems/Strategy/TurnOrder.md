---
tags: ["server", "strategy", "module"]
summary: "Advance a turn roster with timeouts, disconnects and stale-turn rejection."
aliases: ["Turn Order"]
---
# TurnOrder

Advance a turn roster with timeouts, disconnects and stale-turn rejection.

Broadcast the current turn number with each prompt. Require a matching player and turn before accepting a command.

**Dependencies**  [[Guard]]

## Interface

- `Turns.new(roster, now, duration)`
- `t:active()`
- `t:advance(user, turn, time)`
- `t:tick(time)`
- `t:leave(user, time)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.TurnOrder)
local t = M.new({ 9, 2, 7 }, 0, 5)
assert(not t:advance(9, 2, 3) and t:advance(9, 1, 4) and t:active() == 2)
assert(t:leave(9, 6) and t:active() == 2 and t:tick(9) and t:active() == 7)
t:leave(7, 10)
t:leave(2, 11)
assert(not t:active() and not t:tick(99))
```

## Related

[[Server modules]] · [[Testing game logic]]
