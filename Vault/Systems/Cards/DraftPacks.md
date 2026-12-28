---
tags: ["server", "cards", "module"]
summary: "Pass a synchronized table of card packs after every seat makes one selection."
aliases: ["Draft Packs"]
---
# DraftPacks

Pass a synchronized table of card packs after every seat makes one selection.

Send each seat its own pack. Use the round revision to reject late choices and a server clock to handle disconnected seats.

**Dependencies**  [[Guard]]

## Interface

- `Draft.new(packs, direction)`
- `Draft.pick(s, turn, seat, index)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.DraftPacks)
local s = M.new({ { "a", "b" }, { "c", "d" } }, -1)
assert(M.pick(s, 1, 1, 1) and not M.pick(s, 1, 1, 2))
assert(M.pick(s, 1, 2, 2) and s.packs[1][1] == "c")
assert(not M.pick(s, 1, 2, 1) and M.pick(s, 2, 1, 1) and M.pick(s, 2, 2, 1))
assert(s.done and table.concat(s.pool[2]) == "db")
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Deck]] · [[Hand]]
