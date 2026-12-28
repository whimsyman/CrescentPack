---
tags: ["server", "multiplayer", "module"]
summary: "Accept one revisable vote per eligible user and resolve ties in a preset order."
aliases: ["Map Vote"]
---
# MapVote

Accept one revisable vote per eligible user and resolve ties in a preset order.

Shuffle the candidate list before opening votes. Remove departures before tallying and close with a server deadline.

**Dependencies**  Standalone

## Interface

- `Vote.new(options, deadline)`
- `poll:cast(user, map, now, eligible)`
- `poll:remove(id)`
- `poll:tally()`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.MapVote)
local p = M.new({ "a", "b" }, 10)
assert(not p:cast(1, "x", 1, true) and p:cast(1, "a", 2, true) and p:cast(1, "b", 4, true))
assert(p:tally() == "b" and not p:cast(2, "a", 10, true))
p:remove(1)
assert(p:tally() == "a")
```

## Related

[[Server modules]] · [[Testing game logic]] · [[MatchBoard]] · [[MatchQueue]] · [[RoundFlow]] · [[TeamDraft]]
