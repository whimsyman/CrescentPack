-- Exploration | Keep the best score per discovery and latch album milestones once, even after loading a prior session.
-- Register a static set of IDs and award thresholds. Record only verified observations. Store the returned snapshot and rewards together inside the owner's trusted profile update. A better shot can replace an earlier score.
local G = require(script.Parent.Guard)
local M = {}
function M.new(catalog, thresholds, saved)
	assert(type(catalog) == "table" and #catalog >= 1 and #catalog <= 2048)
	assert(type(thresholds) == "table" and #thresholds <= 128)
	local known, scores, paid, awards = {}, {}, {}, {}
	local count, points = 0, 0
	for i = 1, #catalog do
		local id = catalog[i]
		assert(G.id(id) and not known[id])
		known[id] = true
	end
	local previous = 0
	for i = 1, #thresholds do
		local n = thresholds[i]
		assert(G.integer(n, previous + 1, #catalog))
		awards[i] = n
		previous = n
	end
	if saved ~= nil then
		assert(type(saved) == "table" and type(saved.scores) == "table" and type(saved.paid) == "table")
		for id, score in saved.scores do
			assert(known[id] and G.integer(score, 1, 100))
			scores[id] = score
			count += 1
			points += score
		end
		for _, n in awards do
			local key = tostring(n)
			if saved.paid[key] == true or count >= n then
				paid[key] = true
			end
		end
	end
	local api = {}
	function api:record(id, score)
		if not known[id] or not G.integer(score, 1, 100) then
			return nil
		end
		local old = scores[id] or 0
		if score <= old then
			return nil
		end
		if old == 0 then
			count += 1
		end
		points += score - old
		scores[id] = score
		local unlocks = {}
		for _, n in awards do
			local key = tostring(n)
			if count >= n and not paid[key] then
				paid[key] = true
				table.insert(unlocks, n)
			end
		end
		return { new = old == 0, gain = score - old, unlocks = unlocks, count = count, points = points }
	end
	function api:snapshot()
		return { scores = table.clone(scores), paid = table.clone(paid) }
	end
	return api
end
return M
