-- Tycoon | Allocate limited power to connected machines in priority order, isolating disconnected circuits.
-- Call after wiring changes. Supply only validated machine records and wires. A machine either receives its entire demand or remains off.
local G = require(script.Parent.Guard)
local Power = {}
function Power.solve(nodes, edges)
	if #edges > 4096 then
		return nil, "wires"
	end
	local graph, ids = {}, {}
	for k, n in nodes do
		if
			not G.id(k)
			or not G.integer(n.draw, 0, 1e6)
			or not G.integer(n.supply, 0, 1e6)
			or not G.integer(n.priority, 0, 1000)
			or #ids >= 1024
		then
			return nil, "node"
		end
		graph[k] = {}
		table.insert(ids, k)
	end
	table.sort(ids)
	for _, edge in edges do
		local a, b = edge[1], edge[2]
		if not graph[a] or not graph[b] or a == b then
			return nil, "wire"
		end
		graph[a][b] = true
		graph[b][a] = true
	end
	local seen, on, spare = {}, {}, {}
	for _, id in ids do
		if seen[id] then
			continue
		end
		local queue, head, out = { id }, 1, 0
		seen[id] = true
		while head <= #queue do
			local k = queue[head]
			head += 1
			out += nodes[k].supply
			for dest in graph[k] do
				if not seen[dest] then
					seen[dest] = true
					table.insert(queue, dest)
				end
			end
		end
		table.sort(queue, function(a, b)
			if nodes[a].priority ~= nodes[b].priority then
				return nodes[a].priority > nodes[b].priority
			end
			return a < b
		end)
		for _, k in queue do
			on[k] = out >= nodes[k].draw
			if on[k] then
				out -= nodes[k].draw
			end
		end
		spare[id] = out
	end
	return on, spare
end
return Power
