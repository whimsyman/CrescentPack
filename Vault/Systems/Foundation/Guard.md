---
tags: ["server", "foundation", "module"]
summary: "Validate network numbers, identifiers and bounded strings before using them."
---
# Guard

Validate network numbers, identifiers and bounded strings before using them.

Call from your server handler before indexing tables. Reject unknown keys with a server-owned allowlist.

**Dependencies**  Standalone

## Interface

- `G.number(x, lo, hi)`
- `G.integer(x, lo, hi)`
- `G.id(s)`
- `G.only(payload, allowed)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Guard)
assert(M.id("iron_ore") and not M.id("../x"))
assert(not M.number(0 / 0) and not M.number(math.huge))
assert(M.integer(5, 1, 6) and not M.integer(2.5) and not M.integer("1"))
assert(not M.only({ price = 1 }, { item = true }))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[ActionRouter]] · [[AirJump]] · [[AssistCredit]] · [[BallisticArc]] · [[Barter]] · [[Blueprint]]
