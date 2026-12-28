-- Survival | Drain hunger, hydration and health by elapsed time with partial-tick starvation.
-- Feed server delta time and a climate multiplier. Use inventory-backed consumables for recovery.
local Guard = require(script.Parent.Guard)
local S = {}
function S.tick(p, dt, c)
	assert(
		Guard.number(dt, 0)
			and Guard.number(c.foodRate, 0)
			and Guard.number(c.waterRate, 0)
			and Guard.number(c.damage, 0)
	)
	local n = table.clone(p)
	local function timeLeft(level, rate)
		if level <= 0 then
			return 0
		end
		return if rate == 0 then math.huge else level / rate
	end
	local safe = math.min(timeLeft(p.food, c.foodRate), timeLeft(p.water, c.waterRate))
	n.food = math.max(0, p.food - c.foodRate * dt)
	n.water = math.max(0, p.water - c.waterRate * dt)
	n.hp = math.max(0, p.hp - c.damage * math.max(0, dt - safe))
	return n
end
function S.consume(p, stats)
	local n = table.clone(p)
	for _, k in { "food", "water" } do
		n[k] = math.clamp(n[k] + (stats[k] or 0), 0, 100)
	end
	return n
end
return S
