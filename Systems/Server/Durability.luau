-- RPG | Apply tool wear and quote a material repair without consuming partial ingredients.
-- Check instance ownership and the action that caused wear. Commit tool state and the returned bag together.
local Guard = require(script.Parent.Guard)
local Inventory = require(script.Parent.Inventory)
local Wear = {}
function Wear.use(tool, cost)
	if not Guard.integer(cost, 1, tool.remaining) then
		return nil
	end
	local nextTool = table.clone(tool)
	nextTool.remaining -= cost
	return nextTool, nextTool.remaining == 0
end
function Wear.repair(tool, bag, def, items, slots)
	if not Guard.integer(tool.remaining, 0, def.max - 1) or not Guard.integer(def.fixPer, 1, def.max) then
		return nil
	end
	local parts = math.ceil((def.max - tool.remaining) / def.fixPer)
	local nextBag = Inventory.apply(bag, { [def.part] = -parts }, items, slots)
	if not nextBag then
		return nil
	end
	local t = table.clone(tool)
	t.remaining = def.max
	return t, nextBag
end
return Wear
