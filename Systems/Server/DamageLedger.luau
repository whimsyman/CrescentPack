-- Combat | Divide a fixed bounty among recent contributors with deterministic integer rounding.
-- Record actual health lost after mitigation. Use positive user IDs and clear the victim ledger when settling a defeat.
local Guard = require(script.Parent.Guard)
local Ledger = {}
function Ledger.record(s, id, amount, now)
	if not Guard.integer(id, 1, 9e15) or not Guard.number(amount, 0.001, 1e6) or not Guard.number(now, 0) then
		return false
	end
	if s.last and now < s.last then
		return false
	end
	if #s >= 1024 then
		table.remove(s, 1)
	end
	s.last = now
	table.insert(s, { id = id, amount = amount, time = now })
	return true
end
function Ledger.settle(s, now, window, points)
	if not Guard.number(now, s.last or 0) or not Guard.number(window, 0, 3600) or not Guard.integer(points, 0, 1e6) then
		return nil
	end
	local total, used = 0, 0
	local damage, reward, order = {}, {}, {}
	for _, r in s do
		if type(r) == "table" and r.time + window >= now then
			damage[r.id] = (damage[r.id] or 0) + r.amount
			total += r.amount
		end
	end
	if total > 0 then
		for id, n in damage do
			local share = n / total * points
			reward[id] = math.floor(share)
			used += reward[id]
			table.insert(order, { id = id, frac = share - reward[id] })
		end
		table.sort(order, function(a, b)
			if a.frac == b.frac then
				return a.id < b.id
			end
			return a.frac > b.frac
		end)
		for i = 1, points - used do
			reward[order[i].id] += 1
		end
	end
	table.clear(s)
	return reward
end
return Ledger
