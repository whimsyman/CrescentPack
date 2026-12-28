-- Obby | Arm, drop and restore breakaway platforms using absolute deadlines.
-- Use a server-owned tile ID per part. Sample the phase on join so late arrivals see the same platform state.
local Guard = require(script.Parent.Guard)
local Tiles = {}
function Tiles.phase(tiles, id, now)
	local q = tiles[id]
	if not q then
		return "solid"
	end
	if now < q.fall then
		return "shaking", q.fall - now
	end
	if now < q.reset then
		return "gone", q.reset - now
	end
	tiles[id] = nil
	return "solid"
end
function Tiles.touch(tiles, id, now, warn, down)
	if
		not Guard.id(id)
		or not Guard.number(now, 0)
		or not Guard.number(warn, 0, 60)
		or not Guard.number(down, 0.1, 600)
	then
		return false
	end
	if Tiles.phase(tiles, id, now) ~= "solid" then
		return false
	end
	tiles[id] = { fall = now + warn, reset = now + warn + down }
	return true
end
function Tiles.restore(tiles, t)
	local ids = {}
	for k, q in tiles do
		if q.reset <= t then
			table.insert(ids, k)
		end
	end
	table.sort(ids)
	for _, k in ids do
		tiles[k] = nil
	end
	return ids
end
return Tiles
