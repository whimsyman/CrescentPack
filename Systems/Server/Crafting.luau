-- Economy | Consume ingredients, charge a fee and create a recipe output in one step.
-- Check the station and recipe unlock server-side first. Output of the same item cannot subsidize a missing ingredient.
local Guard = require(script.Parent.Guard)
local Rewards = require(script.Parent.Rewards)
local Craft = {}
function Craft.make(p, config, id, batches)
	if not Guard.id(id) or not Guard.integer(batches, 1, 99) then
		return nil, "request"
	end
	local recipe = config.recipes[id]
	if not recipe then
		return nil, "recipe"
	end
	local delta = {}
	for item, n in recipe.needs do
		if not Guard.integer(n, 1) or ((p.bag or {})[item] or 0) < n * batches then
			return nil, "ingredients"
		end
		delta[item] = -n * batches
	end
	for item, n in recipe.makes do
		if not Guard.integer(n, 1) then
			return nil, "output"
		end
		delta[item] = (delta[item] or 0) + n * batches
	end
	local fee = recipe.fee or 0
	if not Guard.integer(fee, 0) then
		return nil, "fee"
	end
	return Rewards.apply(p, { items = delta, money = { [recipe.currency or "coin"] = -fee * batches } }, config)
end
return Craft
