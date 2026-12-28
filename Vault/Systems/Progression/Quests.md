---
tags: ["server", "progression", "module"]
summary: "Track ordered objectives, cap progress and settle the last reward once."
---
# Quests

Track ordered objectives, cap progress and settle the last reward once.

Send progress from trusted server events. A quest can require several kinds of actions in a specific order.

**Dependencies**  [[Guard]] · [[Rewards]]

## Interface

- `Quests.advance(p, c, id, event, amount)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`capacity`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Quests)
local c = {
	quests = {
		intro = {
			steps = { { event = "wood", goal = 2 }, { event = "build", goal = 1 } },
			reward = {
				money = { gem = 5 },
			},
		},
	},
}
assert(not M.advance({}, c, "intro", "build", 10))
local p = M.advance({}, c, "intro", "wood", 30)
local n, done = M.advance(p, c, "intro", "build", 1)
assert(done and n.money.gem == 5 and not M.advance(n, c, "intro", "build", 1))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DailyMissions]] · [[DailyRewards]] · [[Experience]] · [[Mailbox]] · [[Prestige]] · [[PromoCodes]]
