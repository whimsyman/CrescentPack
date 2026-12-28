-- Simulation | Discover recipes by matching exact unordered ingredient multisets.
-- Resolve the recipe on the server and use Crafting to perform the inventory exchange separately.
local Guard = require(script.Parent.Guard)
local Book = {}
local function key(ingredients)
	local parts = {}
	for id, n in ingredients do
		if not Guard.id(id) or not Guard.integer(n, 1, 999) then
			return nil
		end
		table.insert(parts, id .. "=" .. n)
	end
	if #parts < 1 or #parts > 32 then
		return nil
	end
	table.sort(parts)
	return table.concat(parts, ",")
end
function Book.index(recipes)
	local byKey = {}
	for id, row in recipes do
		local k = key(row.needs)
		assert(k and not byKey[k], "Ambiguous ingredients")
		byKey[k] = id
	end
	return function(items)
		return byKey[key(items)]
	end
end
return Book
