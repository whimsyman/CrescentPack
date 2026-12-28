---
tags: ["server", "progression", "module"]
summary: "Apply bounded faction standing and collect newly crossed rank thresholds."
---
# Reputation

Apply bounded faction standing and collect newly crossed rank thresholds.

Use a sorted list of permanent threshold IDs. Keep claimed unlocks when standing falls to prevent repeat payouts.

**Dependencies**  [[Guard]]

## Interface

- `Rep.change(old, amount, levels)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Reputation)
local levels = { { id = "crew", at = 5 }, { id = "chief", at = 15 } }
local p, g = M.change({ value = 0 }, 20, levels)
assert(#g == 2 and p.rank == "chief")
p = M.change(p, -15, levels)
assert(p.rank == "crew")
local n, again = M.change(p, 13, levels)
assert(n.rank == "chief" and #again == 0 and not M.change(n, 0 / 0, levels))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DailyMissions]] · [[DailyRewards]] · [[Experience]] · [[Mailbox]] · [[Prestige]] · [[PromoCodes]]
