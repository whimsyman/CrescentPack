---
tags: ["server", "progression", "module"]
summary: "Grant earned free or premium pass tiers with independent claim records."
aliases: ["Season Pass"]
---
# SeasonPass

Grant earned free or premium pass tiers with independent claim records.

Verify ownership on the server. Use a new season ID for each track and never trust a premium flag from a client.

**Dependencies**  [[Guard]] · [[Rewards]]

## Interface

- `Pass.claim(p, c, tier, lane, owned)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.SeasonPass)
local c = {
	season = {
		id = "rain",
		track = { { points = 30, free = { money = { g = 2 } }, premium = { money = {
			g = 4,
		} } } },
	},
}
local a = M.claim({ points = { rain = 30 } }, c, 1, "free", false)
assert(not M.claim(a, c, 1, "free", false) and not M.claim(a, c, 1, "premium", false))
assert(M.claim(a, c, 1, "premium", true).money.g == 6)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DailyMissions]] · [[DailyRewards]] · [[Experience]] · [[Mailbox]] · [[Prestige]] · [[PromoCodes]]
