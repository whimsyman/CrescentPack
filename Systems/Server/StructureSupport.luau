-- Building | Find unsupported building pieces after removing a post, wall or foundation.
-- Construct a graph from verified attachment sockets. Ask for a preview of affected pieces before committing removal, especially on a shared build.
local G = require(script.Parent.Guard)
local S = {}
function S.preview(records, removed)
	if removed ~= nil and (not G.id(removed) or not records[removed]) then
		return nil, "missing"
	end
	local reached, queue = {}, {}
	local edges = {}
	local n = 0
	for id, row in records do
		n += 1
		if n > 2048 or not G.id(id) or type(row.supports) ~= "table" or #row.supports > 24 then
			return nil, "record"
		end
		edges[id] = {}
		if row.grounded and id ~= removed then
			reached[id] = true
			table.insert(queue, id)
		end
	end
	for id, row in records do
		for _, target in row.supports do
			if not records[target] or target == id then
				return nil, "link"
			end
			if id ~= removed and target ~= removed then
				table.insert(edges[id], target)
			end
		end
	end
	local head = 1
	while head <= #queue do
		local x = queue[head]
		head += 1
		for _, child in edges[x] do
			if not reached[child] then
				reached[child] = true
				table.insert(queue, child)
			end
		end
	end
	local lost = {}
	for id in records do
		if not reached[id] and id ~= removed then
			table.insert(lost, id)
		end
	end
	table.sort(lost)
	return lost
end
return S
