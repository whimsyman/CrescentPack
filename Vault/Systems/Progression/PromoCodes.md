---
tags: ["server", "progression", "module"]
summary: "Redeem bounded case-insensitive promo codes with activation, expiry and replay checks."
aliases: ["Promo Codes"]
---
# PromoCodes

Redeem bounded case-insensitive promo codes with activation, expiry and replay checks.

Store the catalog in server-only config. Apply RateLimit before exposing code validation through a remote.

**Dependencies**  [[Guard]] · [[Rewards]]

## Interface

- `Codes.claim(p, code, now, c)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.PromoCodes)
local c = { codes = { HELLO = { opens = 3, expires = 6, reward = { money = { g = 1 } } } } }
local p = M.claim({}, "hello", 3, c)
assert(p.money.g == 1 and not M.claim(p, "HELLO", 4, c))
assert(not M.claim({}, "hello", 6, c) and not M.claim({}, "hello", 1, c))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DailyMissions]] · [[DailyRewards]] · [[Experience]] · [[Mailbox]] · [[Prestige]] · [[Quests]]
