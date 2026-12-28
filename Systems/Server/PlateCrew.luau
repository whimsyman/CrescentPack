-- Co-op | Hold several distinct pressure plates with a different character on each for an uninterrupted interval.
-- Sample trusted contacts together each tick. Supply at most one verified occupant per plate. Missing, changed, repeated or stale contacts restart the hold. A completed mechanism stays latched until reset.
local G = require(script.Parent.Guard)
local M = {}
function M.new(plates, hold, maxGap)
	assert(type(plates) == "table" and #plates >= 2 and #plates <= 16)
	assert(G.number(hold, 0.05, 300) and G.number(maxGap, 0.01, 5))
	local names, seen = {}, {}
	for i = 1, #plates do
		local id = plates[i]
		assert(G.id(id) and not seen[id])
		names[i] = id
		seen[id] = true
	end
	local last, since, roster, latched = 0, nil, {}, false
	local api = {}
	function api:sample(now, contacts)
		if not G.number(now, last) or type(contacts) ~= "table" then
			return nil
		end
		if latched then
			return 1, false
		end
		local members, nextRoster = {}, {}
		local stable = now - last <= maxGap
		last = now
		for _, id in names do
			local user = contacts[id]
			if not G.integer(user, 1, 9007199254740991) or members[user] then
				since = nil
				roster = {}
				return 0, false
			end
			if roster[id] ~= user then
				stable = false
			end
			members[user] = true
			nextRoster[id] = user
		end
		if not stable or since == nil then
			since = now
		end
		roster = nextRoster
		local progress = math.clamp((now - since) / hold, 0, 1)
		if progress == 1 then
			latched = true
		end
		return progress, latched
	end
	function api:reset()
		since, roster, latched = nil, {}, false
	end
	return api
end
return M
