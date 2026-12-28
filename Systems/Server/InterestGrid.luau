-- World | Index actors in sparse world cells and query nearby IDs with exact horizontal distance.
-- Update from server snapshots. Remove despawned actors and use the result as a broad phase before height and visibility checks.
local Guard = require(script.Parent.Guard)
local Index = {}
function Index.new(size)
	assert(Guard.number(size, 1, 1024))
	local cells, actors = {}, {}
	local function key(x, z)
		return tostring(x) .. "," .. tostring(z)
	end
	local api = {}
	function api:remove(id)
		local p = actors[id]
		if not p then
			return false
		end
		local c = cells[p.k]
		c[id] = nil
		if not next(c) then
			cells[p.k] = nil
		end
		actors[id] = nil
		return true
	end
	function api:move(id, x, z)
		if not Guard.id(id) or not Guard.number(x, -1e6, 1e6) or not Guard.number(z, -1e6, 1e6) then
			return false
		end
		self:remove(id)
		local k = key(math.floor(x / size), math.floor(z / size))
		local row = { x = x, z = z, k = k }
		actors[id] = row
		cells[k] = cells[k] or {}
		cells[k][id] = row
		return true
	end
	function api:query(x, z, r)
		if not Guard.number(r, 0, 32 * size) or not Guard.number(x, -1e6, 1e6) or not Guard.number(z, -1e6, 1e6) then
			return nil
		end
		local ids = {}
		for i = math.floor((x - r) / size), math.floor((x + r) / size) do
			for j = math.floor((z - r) / size), math.floor((z + r) / size) do
				local bucket = cells[key(i, j)]
				if bucket then
					for id, p in bucket do
						if (p.x - x) ^ 2 + (p.z - z) ^ 2 <= r * r then
							table.insert(ids, id)
						end
					end
				end
			end
		end
		table.sort(ids)
		return ids
	end
	return api
end
return Index
