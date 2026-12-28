-- World | Place ordered locks on a maze path and position each key on its accessible side.
-- Use a tree from Maze.carve. Open both sides of each door after the server confirms the key.
local Maze = require(script.Parent.Maze)
local Guard = require(script.Parent.Guard)
local Dungeon = {}
function Dungeon.build(w, h, count, random)
	local m = Maze.carve(w, h, random)
	local reverse = { m.exit }
	local current = m.exit
	while current ~= 1 do
		for _, j in m.links[current] do
			if m.depth[j] < m.depth[current] then
				current = j
				break
			end
		end
		table.insert(reverse, current)
	end
	assert(Guard.integer(count, 0, math.floor((#reverse - 1) / 2)))
	m.keys = {}
	m.locks = {}
	local start = 1
	for id = 1, count do
		local gate = 1 + math.floor((#reverse - 1) * id / (count + 1))
		local keyAt = random(start, gate)
		local cell = reverse[#reverse + 1 - keyAt]
		m.keys[cell] = id
		table.insert(m.locks, { a = reverse[#reverse + 1 - gate], b = reverse[#reverse - gate], id = id, cell = cell })
		start = gate + 1
	end
	return m
end
return Dungeon
