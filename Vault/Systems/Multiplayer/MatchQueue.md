---
tags: ["server", "multiplayer", "module"]
summary: "Queue intact parties, reject duplicate membership and fill matches without splitting friends."
aliases: ["Match Queue"]
---
# MatchQueue

Queue intact parties, reject duplicate membership and fill matches without splitting friends.

Reserve the resulting roster before teleport. Players in a party leave the queue together and can be requeued on failure.

**Dependencies**  [[Guard]]

## Interface

- `Queue.new(capacity)`
- `q:join(group)`
- `q:leave(id)`
- `q:take(minimum)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.MatchQueue)
local q = M.new(3)
assert(q:join({ 1, 2 }) and not q:join({ 2 }) and not q:take(3))
assert(q:join({ 3, 4 }) and q:join({ 5 }))
local ids = q:take(3)
assert(ids[3] == 5 and #q:leave(4) == 2)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[MapVote]] · [[MatchBoard]] · [[RoundFlow]] · [[TeamDraft]]
