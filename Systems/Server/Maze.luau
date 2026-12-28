-- World | Carve a connected rectangular maze with a reproducible spanning tree and a far exit.
-- Inject Random.new(seed) through an integer callback. Place wall segments only on boundaries and edges absent from the graph.
local Guard = require(script.Parent.Guard)
local Maze = {}
function Maze.carve(w, h, random)
	assert(Guard.integer(w, 2, 96) and Guard.integer(h, 2, 96))
	local links, depth = {}, {}
	for i = 1, w * h do
		links[i] = {}
	end
	local stack = { 1 }
	depth[1] = 0
	local far = 1
	while #stack > 0 do
		local i = stack[#stack]
		local candidates = {}
		local function offer(j)
			if not depth[j] then
				table.insert(candidates, j)
			end
		end
		if i > w then
			offer(i - w)
		end
		if i <= w * (h - 1) then
			offer(i + w)
		end
		if i % w ~= 0 then
			offer(i + 1)
		end
		if i % w ~= 1 then
			offer(i - 1)
		end
		if #candidates == 0 then
			table.remove(stack)
			continue
		end
		local j = candidates[random(1, #candidates)]
		assert(j)
		table.insert(links[i], j)
		table.insert(links[j], i)
		depth[j] = depth[i] + 1
		if depth[j] > depth[far] then
			far = j
		end
		table.insert(stack, j)
	end
	return { links = links, depth = depth, exit = far, width = w, height = h }
end
return Maze
