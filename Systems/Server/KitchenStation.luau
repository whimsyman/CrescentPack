-- Simulation | Time a shared hotplate with exclusive tickets, heat changes, a cooked window and spoilage.
-- Resolve recipe timing and inventory on the server before starting. Integrate the old heat before changing the dial. Plate once using the original ticket and owner, or abort on disconnect. An elapsed-time limit prevents a cold station from being held forever.
local G = require(script.Parent.Guard)
local M = {}
function M.new(limit)
	assert(G.number(limit, 1, 3600))
	local stove = {}
	local counter, last, active = 0, 0, nil
	local function advance(now)
		if not G.number(now, last, 1e12) then
			return false
		end
		if active then
			active.progress += active.heat * (now - last)
			if now >= active.deadline then
				active = nil
			end
		end
		last = now
		return true
	end
	local function valid(user, ticket, now)
		return active ~= nil and user == active.user and ticket == active.ticket and advance(now) and active ~= nil
	end
	local function phase()
		if active.progress >= active.burn then
			return "burned"
		end
		if active.progress >= active.ready then
			return "ready"
		end
		return "raw"
	end
	function stove:start(user, recipe, now, ready, burn)
		if
			not G.integer(user, 1, 9007199254740991)
			or not G.id(recipe)
			or not G.number(ready, 0.01, limit)
			or not G.number(burn, ready + 0.01, 2 * limit)
		then
			return nil
		end
		if not advance(now) or active then
			return nil
		end
		counter += 1
		active =
			{ ticket = counter, user = user, id = recipe, ready = ready, burn = burn, progress = 0, heat = 1, deadline = now
				+ limit }
		return counter
	end
	function stove:heat(user, ticket, now, level)
		if not G.number(level, 0, 2) or not valid(user, ticket, now) then
			return false
		end
		active.heat = level
		return true
	end
	function stove:read(now)
		if not advance(now) then
			return nil
		end
		if not active then
			return "empty"
		end
		return phase(), active.progress, active.heat, active.id
	end
	function stove:plate(user, ticket, now)
		if not valid(user, ticket, now) then
			return nil
		end
		local state = phase()
		if state == "raw" then
			return nil
		end
		local id = active.id
		active = nil
		return state, id
	end
	function stove:abort(user, ticket, now)
		if not valid(user, ticket, now) then
			return false
		end
		active = nil
		return true
	end
	return stove
end
return M
