---
tags: ["server", "world", "module"]
summary: "Place ordered locks on a maze path and position each key on its accessible side."
aliases: ["Dungeon Keys"]
---
# DungeonKeys

Place ordered locks on a maze path and position each key on its accessible side.

Use a tree from Maze.carve. Open both sides of each door after the server confirms the key.

**Dependencies**  [[Guard]] · [[Maze]]

## Interface

- `Dungeon.build(w, h, count, random)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.DungeonKeys)
local m = M.build(6, 6, 3, function(a)
	return a
end)
local last = 0
for _, lock in m.locks do
	assert(m.depth[lock.a] < m.depth[lock.b])
	assert(m.depth[lock.cell] >= last and m.depth[lock.cell] <= m.depth[lock.a])
	assert(m.keys[lock.cell] == lock.id)
	last = m.depth[lock.b]
end
```

## Related

[[Server modules]] · [[Testing game logic]] · [[Expedition]] · [[DayNight]] · [[InterestGrid]] · [[Maze]] · [[Mechanism]] · [[PropMotion]]
