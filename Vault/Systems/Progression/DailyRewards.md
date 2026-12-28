---
tags: ["server", "progression", "module"]
summary: "Advance a UTC day streak, wrap the reward cycle and recover after a missed day."
aliases: ["Daily Rewards"]
---
# DailyRewards

Advance a UTC day streak, wrap the reward cycle and recover after a missed day.

Use server Unix seconds. Save the day stamp and reward together so retries cannot grant the same day twice.

**Dependencies**  [[Guard]] · [[Rewards]]

## Interface

- `Daily.claim(p, now, c)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`already` · `schedule`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.DailyRewards)
local c = { days = { { money = { gold = 1 } }, { money = { gold = 2 } } } }
local a = M.claim({}, 86399, c)
assert(not M.claim(a, 86399, c))
local b = M.claim(a, 86400, c)
assert(b.streak == 2 and b.money.gold == 3 and M.claim(b, 86400 * 4, c).streak == 1)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DailyMissions]] · [[Experience]] · [[Mailbox]] · [[Prestige]] · [[PromoCodes]] · [[Quests]]
