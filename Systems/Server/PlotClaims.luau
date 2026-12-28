-- Tycoon | Assign plots exclusively, track owners both ways and release a slot on departure.
-- Use a server-provided list of plot IDs. A repeat request by the same owner returns the existing plot.
local Claims = {}
function Claims.new(ids)
	local occupied, owned = {}, {}
	local api = {}
	function api:claim(user, preferred)
		if owned[user] then
			return owned[user]
		end
		for _, id in ids do
			if not occupied[id] and (preferred == nil or preferred == id) then
				occupied[id] = user
				owned[user] = id
				return id
			end
		end
		return nil
	end
	function api:owner(id)
		return occupied[id]
	end
	function api:release(user)
		local id = owned[user]
		if id then
			owned[user] = nil
			occupied[id] = nil
		end
		return id
	end
	return api
end
return Claims
