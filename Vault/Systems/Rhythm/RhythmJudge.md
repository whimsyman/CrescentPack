---
tags: ["server", "rhythm", "module"]
summary: "Assign input to the nearest unclaimed timing window and count expired notes."
aliases: ["Rhythm Judge"]
---
# RhythmJudge

Assign input to the nearest unclaimed timing window and count expired notes.

Use a server song clock and a bounded offset measured by the server. Never accept a client-provided grade.

**Dependencies**  [[Guard]]

## Interface

- `Judge.new(times, perfect, good)`
- `api:expire(t)`
- `api:hit(t)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.RhythmJudge)
local j = M.new({ 1, 1.1, 2 }, 0.03, 0.09)
local grade, i = j:hit(1.08)
assert(i == 2 and grade == "perfect" and j:hit(1.07) == "good" and not j:hit(1.07))
assert(j:expire(2.4) == 1 and j:expire(3) == 0)
```

## Related

[[Server modules]] · [[Testing game logic]]
