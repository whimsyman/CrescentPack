---
tags: ["server", "multiplayer", "module"]
summary: "Run map voting, a balanced roster, round-scoped score events and exactly one result at the server deadline."
aliases: ["Match Board"]
---
# MatchBoard

Run map voting, a balanced roster, round-scoped score events and exactly one result at the server deadline.

Update connected ratings on every join or removal and advance with server time. Use a server event number per round. Tied scores return no winner.

**Dependencies**  [[Guard]] · [[MapVote]] · [[RoundFlow]] · [[TeamDraft]]

## Interface

- `Match.new(c)`
- `api:set(user, rating)`
- `api:vote(user, choice, now)`
- `api:tick(now)`
- `api:point(user, id, event, now, count)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.MatchBoard)
local m = M.new({ minimum = 2, teams = 2, countdown = 5, active = 10, results = 2, maps = { "dock", "peak" } })
m:set(1, 20)
m:set(2, 25)
assert(m:tick(0).phase == "countdown" and m:vote(2, "peak", 2))
m:set(2, nil)
assert(m:tick(3).phase == "waiting")
m:set(2, 25)
m:tick(4)
assert(not m:vote(3, "peak", 7))
local r = m:tick(9)
assert(r.map == "dock" and r.teams[1] ~= r.teams[2])
assert(m:point(1, r.id, 1, 11, 3) and not m:point(1, r.id, 1, 12, 3))
assert(not m:point(2, r.id, 2, 19, 6))
local final = m:tick(19)
assert(final.winner == r.teams[1] and not m:tick(19) and m:tick(21).phase == "waiting")
assert(not m:point(2, r.id, 2, 22, 9))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[MapVote]] · [[MatchQueue]] · [[RoundFlow]] · [[TeamDraft]]
