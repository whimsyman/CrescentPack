---
tags: ["server", "progression", "module"]
summary: "Carry XP through multiple level-ups using a cost curve and a level cap."
---
# Experience

Carry XP through multiple level-ups using a cost curve and a level cap.

Pass a server-owned array of costs. Return the number of level changes so the caller can grant one-time rewards.

**Dependencies**  [[Guard]]

## Interface

- `XP.award(state, points, costs)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Experience)
local p, n = M.award({}, 35, { 10, 20, 60 })
assert(p.level == 3 and p.xp == 5 and n == 2)
assert(M.award(p, 90, { 10, 20, 60 }).xp == 0 and not M.award(p, -4, {}))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DailyMissions]] · [[DailyRewards]] · [[Mailbox]] · [[Prestige]] · [[PromoCodes]] · [[Quests]]
