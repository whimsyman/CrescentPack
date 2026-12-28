---
tags: ["server", "world", "module"]
summary: "Carve a connected rectangular maze with a reproducible spanning tree and a far exit."
---
# Maze

Carve a connected rectangular maze with a reproducible spanning tree and a far exit.

Inject Random.new(seed) through an integer callback. Place wall segments only on boundaries and edges absent from the graph.

**Dependencies**  [[Guard]]

## Interface

- `Maze.carve(w, h, random)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Maze)
local m = M.carve(9, 11, function(_, max)
	return max
end)
local edges = 0
for i, links in m.links do
	assert(m.depth[i] ~= nil and m.depth[i] <= m.depth[m.exit])
	for _, j in links do
		edges += 1
		assert(table.find(m.links[j], i))
	end
end
assert(edges == 196)
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DungeonKeys]] · [[DayNight]] · [[Expedition]] · [[InterestGrid]] · [[Mechanism]] · [[PropMotion]]
