---
tags: ["server", "exploration", "module"]
summary: "Keep the best score per discovery and latch album milestones once, even after loading a prior session."
aliases: ["Field Journal"]
---
# FieldJournal

Keep the best score per discovery and latch album milestones once, even after loading a prior session.

Register a static set of IDs and award thresholds. Record only verified observations. Store the returned snapshot and rewards together inside the owner's trusted profile update. A better shot can replace an earlier score.

**Dependencies**  [[Guard]]

## Interface

- `M.new(catalog, thresholds, saved)`
- `api:record(id, score)`
- `api:snapshot()`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.FieldJournal)
local list = { "Crane", "Newt", "Lynx" }
local journal = M.new(list, { 1, 2, 3 })
local first = journal:record("Crane", 25)
assert(first.new and first.unlocks[1] == 1 and first.count == 1)
assert(not journal:record("Crane", 25) and not journal:record("Frog", 50))
local better = journal:record("Crane", 70)
assert(better.gain == 45 and not better.new and #better.unlocks == 0)
local photo = journal:record("Newt", 35)
assert(photo.points == 105 and photo.unlocks[1] == 2)
local saved = journal:snapshot()
local copy = M.new(list, { 1, 2, 3 }, saved)
saved.scores.Crane = 99
assert(copy:record("Crane", 80).gain == 10 and journal:snapshot().scores.Crane == 70)
assert(not copy:record("Lynx", 101) and not copy:record("Lynx", 0 / 0))
local final = copy:record("Lynx", 100)
assert(final.count == 3 and final.points == 215 and #final.unlocks == 1 and final.unlocks[1] == 3)
assert(not pcall(M.new, list, { 2, 2 }) and not pcall(M.new, { "A", "A" }, { 1 }))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[CameraHunt]]
