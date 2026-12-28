-- Simulation | Manage one cast per player, a randomized bite window and a weighted catch.
-- Check server distance to water and bait cost. Use separate server random rolls for wait time and catch.
local Guard = require(script.Parent.Guard)
local Loot = require(script.Parent.WeightedLoot)
local F = {}
function F.new(config)
	local casts = {}
	local api = {}
	function api:cast(user, now, roll)
		if not Guard.number(roll, 0, 1) or not Guard.number(now) or (casts[user] and casts[user].expires >= now) then
			return nil
		end
		local bite = now + config.minWait + (config.maxWait - config.minWait) * roll
		casts[user] = { bite = bite, expires = bite + config.window }
		return bite
	end
	function api:reel(user, now, roll)
		local row = casts[user]
		casts[user] = nil
		if not row or not Guard.number(now, row.bite, row.expires) then
			return nil
		end
		return Loot.draw(config.fish, roll)
	end
	function api:cancel(user)
		casts[user] = nil
	end
	return api
end
return F
