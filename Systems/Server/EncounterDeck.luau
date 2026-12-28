-- Combat | Spend a threat budget on weighted enemy groups while respecting per-type caps.
-- Use trusted templates with positive costs. Reserve spawn points first and resolve each returned ID to a server prefab.
local Guard = require(script.Parent.Guard)
local Encounter = {}
function Encounter.roll(defs, budget, maxUnits, random)
	assert(Guard.integer(budget, 0, 1e6) and Guard.integer(maxUnits, 0, 256))
	local counts, wave = {}, {}
	for _ = 1, maxUnits do
		local total = 0
		local eligible = {}
		for _, e in defs do
			assert(Guard.id(e.id) and Guard.integer(e.cost, 1) and Guard.integer(e.weight, 1, 10000))
			if e.cost <= budget and (counts[e.id] or 0) < (e.cap or maxUnits) then
				total += e.weight
				table.insert(eligible, { upto = total, enemy = e })
			end
		end
		if total == 0 then
			break
		end
		local n = random(1, total)
		assert(Guard.integer(n, 1, total))
		for _, pick in eligible do
			if n <= pick.upto then
				local e = pick.enemy
				counts[e.id] = (counts[e.id] or 0) + 1
				budget -= e.cost
				table.insert(wave, e.id)
				break
			end
		end
	end
	return wave, budget
end
return Encounter
