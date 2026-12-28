-- Commerce | Calculate changing pity odds and transact a single egg with a policy gate.
-- Preview the exact current odds before payment. Identify paid currency on the server and disable the offer when policy information is missing.
local Loot = require(script.Parent.WeightedLoot)
local Rewards = require(script.Parent.Rewards)
local Guard = require(script.Parent.Guard)
local Eggs = {}
function Eggs.pool(profile, egg, allowed)
	if egg.paid ~= false and allowed ~= true then
		return nil, "policy"
	end
	local misses = (profile.pity or {})[egg.id] or 0
	if egg.guarantee and misses + 1 >= egg.guarantee then
		return { { id = egg.rare, weight = 1 } }
	end
	return egg.entries
end
function Eggs.preview(p, e, allowed)
	local pool = Eggs.pool(p, e, allowed)
	return if pool then Loot.odds(pool) else nil
end
function Eggs.roll(profile, egg, allowed, config, roll)
	local pool = Eggs.pool(profile, egg, allowed)
	if not pool or not Guard.integer(egg.cost, 0) then
		return nil, "blocked"
	end
	local id = Loot.draw(pool, roll)
	if not id then
		return nil, "odds"
	end
	local nextProfile, err =
		Rewards.apply(profile, { money = { [egg.currency] = -egg.cost }, items = { [id] = 1 } }, config)
	if not nextProfile then
		return nil, err
	end
	nextProfile.pity = table.clone(profile.pity or {})
	nextProfile.pity[egg.id] = if id == egg.rare then 0 else (nextProfile.pity[egg.id] or 0) + 1
	return nextProfile, id
end
return Eggs
