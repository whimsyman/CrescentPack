---
tags: ["server", "world", "module"]
summary: "Play a seeded dungeon from the first cell to the exit with server-checked moves, locks, keys and an end state."
---
# Expedition

Play a seeded dungeon from the first cell to the exit with server-checked moves, locks, keys and an end state.

Build once per run. Keep the returned map on the server and expose only explored cells. Verify proximity to a door before moving the party.

**Dependencies**  [[DungeonKeys]] · [[Guard]]

## Interface

- `Expedition.new(w, h, n, rng)`
- `api:view()`
- `api:step(dest, expected)`

## Rejection cases

The calling service should handle these results before updating the UI or committing state.

`door` · `locked` · `stale`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Expedition)
local run, map = M.new(5, 6, 2, function(a)
	return a
end)
assert(not run:step(0, 0) and not run:step(map.exit, 100))
local path = { map.exit }
while path[1] ~= 1 do
	local current = path[1]
	for _, cell in ipairs(map.links[current]) do
		if map.depth[cell] < map.depth[current] then
			table.insert(path, 1, cell)
			break
		end
	end
end
local s = run:view()
for i = 2, #path do
	local last = s
	s = run:step(path[i], s.revision)
	assert(s and not run:step(path[i], last.revision))
end
assert(s.done and s.keys[1] and s.keys[2] and not run:step(path[#path - 1], s.revision))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DayNight]] · [[DungeonKeys]] · [[InterestGrid]] · [[Maze]] · [[Mechanism]] · [[PropMotion]]
