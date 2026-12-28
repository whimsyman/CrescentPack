---
tags: ["server", "roleplay", "module"]
summary: "Manage revocable home keys with time limits and separate visit, decorate and storage privileges."
aliases: ["Housing Access"]
---
# HousingAccess

Manage revocable home keys with time limits and separate visit, decorate and storage privileges.

Use the property owner ID from the server. Check again when an edit commits so a key revoked during a long placement cannot be reused.

**Dependencies**  [[Guard]]

## Interface

- `Keys.grant(deed, actor, member, role, expires, now)`
- `Keys.revoke(deed, actor, member)`
- `Keys.can(deed, member, action, now)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`full`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.HousingAccess)
local owner = { owner = 1, keys = {} }
local a = M.grant(owner, 1, 4, "builder", 100, 5)
assert(a and not M.can(owner, 4, "decorate", 6))
assert(M.can(a, 4, "decorate", 6) and not M.can(a, 4, "store", 6))
assert(not M.can(a, 4, "enter", 100))
assert(not M.grant(a, 4, 5, "resident", 150, 7))
assert(not M.can(M.revoke(a, 1, 4), 4, "enter", 9))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[CheckIn]] · [[ParcelRoute]] · [[WorkOrders]]
