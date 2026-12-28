---
tags: ["server", "progression", "module"]
summary: "Rotate a daily objective list at a configurable reset hour and settle all matching quest steps atomically."
aliases: ["Daily Missions"]
---
# DailyMissions

Rotate a daily objective list at a configurable reset hour and settle all matching quest steps atomically.

Assign one monotonic revision per accepted server event. Persist it with the rewards. Use a stable schedule and a separate namespace from permanent quests.

**Dependencies**  [[Guard]] · [[Quests]]

## Interface

- `Daily.list(c, now)`
- `Daily.apply(p, c, now, revision, event, amount)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`event` · `inactive` · `schedule`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.DailyMissions)
local function q(bundle)
	return { steps = { { event = "run", goal = 1 } }, reward = bundle }
end
local c = {
	resetHour = 2,
	schedule = { { "a", "b" }, { "a" } },
	items = { pie = { stack = 2 } },
	slots = 0,
	quests = { a = q({ money = { gold = 3 } }), b = q({ items = { pie = 1 } }) },
}
local p = { quests = { story = { index = 2, count = 0 } } }
assert(not M.apply(p, c, 7200, 1, "run", 1) and not p.money)
c.slots = 1
local a, list = M.apply(p, c, 7200, 1, "run", 1)
assert(#list == 2 and a.money.gold == 3 and a.bag.pie == 1 and a.quests.story.index == 2)
assert(not M.apply(a, c, 7200, 1, "run", 1) and not M.apply(a, c, 93599, 2, "run", 1))
local b = M.apply(a, c, 93600, 2, "run", 1)
assert(b.money.gold == 6 and b.bag.pie == 1 and not M.apply(b, c, 7200, 3, "run", 1))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DailyRewards]] · [[Experience]] · [[Mailbox]] · [[Prestige]] · [[PromoCodes]] · [[Quests]]
