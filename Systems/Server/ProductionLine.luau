-- Tycoon | Advance a bounded crafting station with input consumption, output backpressure and capped catch-up.
-- Keep input and output counts on the server. Carry partial progress between ticks and discard elapsed time when a station is blocked.
local G = require(script.Parent.Guard)
local Line = {}
function Line.step(state, recipe, now, powered)
	if
		not G.integer(now, state.last, 1e12)
		or not G.integer(recipe.duration, 1, 86400)
		or not G.integer(recipe.needs, 1, 1e6)
		or not G.integer(recipe.yields, 1, 1e6)
		or not G.integer(recipe.space, 0, 1e9)
	then
		return nil, "config"
	end
	if
		not G.integer(state.input, 0, 1e9)
		or not G.integer(state.output, 0, recipe.space)
		or not G.integer(state.progress, 0, recipe.duration - 1)
	then
		return nil, "state"
	end
	local n = table.clone(state)
	n.last = now
	if powered ~= true then
		return n, 0
	end
	local max = math.min(math.floor(n.input / recipe.needs), math.floor((recipe.space - n.output) / recipe.yields))
	if max == 0 then
		return n, 0
	end
	local elapsed = math.min(now - state.last, 3600) + state.progress
	local count = math.min(max, math.floor(elapsed / recipe.duration))
	n.input -= count * recipe.needs
	n.output += count * recipe.yields
	n.progress = if count == max then 0 else elapsed % recipe.duration
	return n, count
end
return Line
