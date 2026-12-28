-- Tower defense | Find a shortest route on a bounded four-way grid and reject placements that seal the exit.
-- Cells have zero-based integer x and z coordinates. Use a shared blocked-cell map for all entrances and test a tentative obstruction before charging for a tower.
local G = require(script.Parent.Guard)
local Router = {}
function Router.new(w, d)
	assert(G.integer(w, 1, 128) and G.integer(d, 1, 128))
	local solid = {}
	local function key(p)
		if type(p) == "table" and G.integer(p.x, 0, w - 1) and G.integer(p.z, 0, d - 1) then
			return p.z * w + p.x
		end
	end
	local function path(start, goal)
		local first, last = key(start), key(goal)
		if not first or not last or solid[first] or solid[last] then
			return nil
		end
		local queue, head, prev = { first }, 1, { [first] = first }
		local function visit(id, from)
			if not solid[id] and prev[id] == nil then
				prev[id] = from
				table.insert(queue, id)
			end
		end
		while head <= #queue do
			local here = queue[head]
			head += 1
			if here == last then
				local track = {}
				repeat
					table.insert(track, { x = here % w, z = math.floor(here / w) })
					if here == first then
						break
					end
					here = prev[here]
				until false
				local out = {}
				for i = #track, 1, -1 do
					table.insert(out, track[i])
				end
				return out
			end
			if here % w > 0 then
				visit(here - 1, here)
			end
			if here % w < w - 1 then
				visit(here + 1, here)
			end
			if here >= w then
				visit(here - w, here)
			end
			if here < w * (d - 1) then
				visit(here + w, here)
			end
		end
		return nil
	end
	local map = { route = path }
	function map:reserve(cell, lanes)
		local id = key(cell)
		if not id or solid[id] or #lanes > 16 then
			return false
		end
		solid[id] = true
		for _, lane in lanes do
			if not path(lane[1], lane[2]) then
				solid[id] = nil
				return false
			end
		end
		return true
	end
	function map:clear(cell)
		local id = key(cell)
		if not id or not solid[id] then
			return false
		end
		solid[id] = nil
		return true
	end
	return map
end
return Router
