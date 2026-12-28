-- World | Play a seeded dungeon from the first cell to the exit with server-checked moves, locks, keys and an end state.
-- Build once per run. Keep the returned map on the server and expose only explored cells. Verify proximity to a door before moving the party.
local Dungeon = require(script.Parent.DungeonKeys)
local G = require(script.Parent.Guard)
local Expedition = {}
function Expedition.new(w, h, n, rng)
	local map = Dungeon.build(w, h, n, rng)
	local gates = {}
	for _, gate in ipairs(map.locks) do
		gates[gate.a] = gates[gate.a] or {}
		gates[gate.b] = gates[gate.b] or {}
		gates[gate.a][gate.b] = gate.id
		gates[gate.b][gate.a] = gate.id
	end
	local pos, revision = 1, 0
	local held, visited = {}, {}
	local function enter(cell)
		pos = cell
		visited[cell] = true
		local key = map.keys[cell]
		if key then
			held[key] = true
		end
	end
	enter(1)
	local api = {}
	function api:view()
		local doors = {}
		for _, cell in ipairs(map.links[pos]) do
			local gate = (gates[pos] or {})[cell]
			table.insert(doors, { cell = cell, blocked = gate ~= nil and not held[gate], seen = visited[cell] == true })
		end
		return { cell = pos, doors = doors, keys = table.clone(held), revision = revision, done = pos == map.exit }
	end
	function api:step(dest, expected)
		if pos == map.exit or expected ~= revision then
			return nil, "stale"
		end
		if not G.integer(dest, 1, #map.links) or not table.find(map.links[pos], dest) then
			return nil, "door"
		end
		local gate = (gates[pos] or {})[dest]
		if gate and not held[gate] then
			return nil, "locked"
		end
		enter(dest)
		revision += 1
		return self:view()
	end
	return api, map
end
return Expedition
