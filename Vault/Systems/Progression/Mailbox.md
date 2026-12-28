---
tags: ["server", "progression", "module"]
summary: "Queue expiring server rewards and claim currency and items together with a durable claim marker."
---
# Mailbox

Queue expiring server rewards and claim currency and items together with a durable claim marker.

Persist the returned inbox, inventory and wallet in one profile revision. Keep claim IDs until the originating job can no longer retry.

**Dependencies**  [[Guard]] · [[Inventory]] · [[Wallet]]

## Interface

- `Mail.queue(box, key, expires, cash, items)`
- `Mail.claim(box, key, now, wallet, bag, catalog, capacity)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`archive` · `input` · `invalid` · `inventory` · `unavailable` · `wallet`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Mailbox)
local box = M.queue({}, "gift", 70, { Coins = 10 }, { Apple = 3 })
local catalog = { Apple = { stack = 2 } }
assert(not M.claim(box, "gift", 30, {}, {}, catalog, 1))
local r = M.claim(box, "gift", 31, {}, {}, catalog, 2)
assert(r.wallet.Coins == 10 and r.bag.Apple == 3)
assert(not M.claim(r.box, "gift", 32, r.wallet, r.bag, catalog, 2))
assert(not M.queue(r.box, "gift", 90, {}, {}))
assert(not M.claim(box, "gift", 70, {}, {}, catalog, 2))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DailyMissions]] · [[DailyRewards]] · [[Experience]] · [[Prestige]] · [[PromoCodes]] · [[Quests]]
