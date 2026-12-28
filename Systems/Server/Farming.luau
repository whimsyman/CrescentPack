-- Simulation | Advance crop stages and apply a bounded watering boost before harvest.
-- Use saved planting times. Clear a ripe plant only after the inventory accepts the crop.
local Guard = require(script.Parent.Guard)
local Farm = {}
function Farm.plant(crop, now, c)
	local def = c[crop]
	if not def or not Guard.number(now) or not Guard.number(def.duration, 1) then
		return nil
	end
	return { id = crop, planted = now, ready = now + def.duration }
end
function Farm.water(row, now, c)
	if row.watered or now >= row.ready or now < row.planted then
		return false
	end
	row.ready = math.max(now, row.ready - math.clamp(c[row.id].boost or 0, 0, c[row.id].duration))
	row.watered = true
	return true
end
function Farm.stage(row, now, c)
	local total = c[row.id].stages
	if now >= row.ready then
		return total, true
	end
	return 1 + math.floor(math.clamp((now - row.planted) / (row.ready - row.planted), 0, 1) * (total - 1)), false
end
return Farm
