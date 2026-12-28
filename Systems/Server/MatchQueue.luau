-- Multiplayer | Queue intact parties, reject duplicate membership and fill matches without splitting friends.
-- Reserve the resulting roster before teleport. Players in a party leave the queue together and can be requeued on failure.
local Guard = require(script.Parent.Guard)
local Queue = {}
function Queue.new(capacity)
	assert(Guard.integer(capacity, 1, 1000))
	local parties = {}
	local members = {}
	local q = {}
	function q:join(group)
		if #group < 1 or #group > capacity then
			return false
		end
		local localIds = {}
		for _, id in group do
			if not Guard.integer(id, 1) or members[id] or localIds[id] then
				return false
			end
			localIds[id] = true
		end
		local party = table.clone(group)
		table.insert(parties, party)
		for _, id in party do
			members[id] = party
		end
		return true
	end
	function q:leave(id)
		local party = members[id]
		if not party then
			return nil
		end
		table.remove(parties, table.find(parties, party))
		for _, member in party do
			members[member] = nil
		end
		return party
	end
	function q:take(minimum)
		if not Guard.integer(minimum, 1, capacity) then
			return nil
		end
		local roster, leaders = {}, {}
		for _, p in parties do
			if #roster + #p <= capacity then
				table.insert(leaders, p[1])
				for _, id in p do
					table.insert(roster, id)
				end
			end
		end
		if #roster < minimum then
			return nil
		end
		for _, id in leaders do
			self:leave(id)
		end
		return roster
	end
	return q
end
return Queue
