-- Progression | Apply bounded faction standing and collect newly crossed rank thresholds.
-- Use a sorted list of permanent threshold IDs. Keep claimed unlocks when standing falls to prevent repeat payouts.
local Guard = require(script.Parent.Guard)
local Rep = {}
function Rep.change(old, amount, levels)
	if not Guard.integer(amount, -1000000, 1000000) or not Guard.integer(old.value, -1e6, 1e6) then
		return nil
	end
	local n = { value = math.clamp(old.value + amount, -1e6, 1e6), seen = table.clone(old.seen or {}) }
	local unlock = {}
	local prev = -math.huge
	for _, level in levels do
		assert(Guard.integer(level.at) and level.at > prev and Guard.id(level.id))
		prev = level.at
		if n.value >= level.at then
			n.rank = level.id
			if not n.seen[level.id] then
				table.insert(unlock, level.id)
				n.seen[level.id] = true
			end
		end
	end
	return n, unlock
end
return Rep
