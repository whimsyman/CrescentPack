-- Obby | Ordered stage progression with monotonic unlocks and replayable respawn selection.
-- Use server-confirmed checkpoint contacts and trusted stage indices. Teleport only to registered spawn points.
local Guard = require(script.Parent.Guard)
local C = {}
function C.touch(p, index, count)
	if not Guard.integer(index, 1, count) then
		return nil
	end
	local n = table.clone(p)
	local last = p.stage or 0
	if index > last + 1 then
		return nil
	end
	n.stage = math.max(index, last)
	n.respawn = index
	return n, index > last
end
function C.respawn(p, spawns)
	local i = math.min(p.respawn or 1, p.stage or 1, #spawns)
	return spawns[math.max(i, 1)]
end
return C
