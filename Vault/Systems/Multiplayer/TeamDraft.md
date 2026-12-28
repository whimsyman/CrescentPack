---
tags: ["server", "multiplayer", "module"]
summary: "Snake draft teams using ratings, then balance sizes and rating totals."
aliases: ["Team Draft"]
---
# TeamDraft

Snake draft teams using ratings, then balance sizes and rating totals.

Give each user one server-owned rating. Break ties by user ID to make a seeded replay unnecessary.

**Dependencies**  [[Guard]]

## Interface

- `Draft.balance(ratings, n)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.TeamDraft)
local t = M.balance({ 100, 90, 80, 70 }, 2)
assert(t[1].total == 170 and t[2].total == 170 and #t[2].members == 2)
assert(M.balance({ 7, 7, 7 }, 2)[1].members[1] == 1)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[MatchBoard]] · [[MapVote]] · [[MatchQueue]] · [[RoundFlow]]
