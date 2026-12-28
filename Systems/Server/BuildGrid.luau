-- Building | Reserve rotated rectangular footprints and reject out-of-bounds or conflicting cells.
-- Use plot-local integral coordinates. Commit server costs after a successful reservation and undo the reservation if payment fails.
local Guard = require(script.Parent.Guard)
local Grid = {}
function Grid.new(width, height)
	assert(Guard.integer(width, 1, 1024) and Guard.integer(height, 1, 1024))
	local map, claims = {}, {}
	local g = {}
	function g:place(id, x, z, w, d, turn)
		if claims[id] or not Guard.id(id) or not Guard.integer(turn, 0, 3) then
			return false
		end
		if
			not Guard.integer(x, 0, width - 1)
			or not Guard.integer(z, 0, height - 1)
			or not Guard.integer(w, 1, 128)
			or not Guard.integer(d, 1, 128)
		then
			return false
		end
		if turn % 2 == 1 then
			w, d = d, w
		end
		if x + w > width or z + d > height then
			return false
		end
		local cells = {}
		for a = x, x + w - 1 do
			for b = z, z + d - 1 do
				local key = a + width * b
				if map[key] then
					return false
				end
				table.insert(cells, key)
			end
		end
		for _, key in cells do
			map[key] = id
		end
		claims[id] = cells
		return true
	end
	function g:remove(id)
		if not claims[id] then
			return false
		end
		for _, key in claims[id] do
			map[key] = nil
		end
		claims[id] = nil
		return true
	end
	return g
end
return Grid
