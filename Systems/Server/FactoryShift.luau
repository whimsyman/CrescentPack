-- Tycoon | Credit powered machines for completed work intervals and settle time before buying more capacity.
-- Use whole server seconds. Call settle before changing wiring or prices. Always persist the time cursor with the money it produced.
local G = require(script.Parent.Guard)
local Grid = require(script.Parent.PowerGrid)
local Tycoon = require(script.Parent.Tycoon)
local Wallet = require(script.Parent.Wallet)
local Shift = {}
function Shift.settle(p, c, now)
	if
		not G.integer(now, 0, 1e12)
		or not G.integer(p.factoryAt or now, 0, now)
		or not G.integer(c.maxSeconds, 1, 604800)
	then
		return nil, "clock"
	end
	local nodes = {}
	for id, active in p.built or {} do
		if active then
			local d = c.machines[id]
			if not d or not G.integer(d.rate or 0, 0, 1e6) then
				return nil, "machine"
			end
			nodes[id] = { supply = d.supply or 0, draw = d.draw or 0, priority = d.priority or 0 }
		end
	end
	local wires = {}
	for _, e in ipairs(c.wires) do
		if nodes[e[1]] and nodes[e[2]] then
			table.insert(wires, e)
		end
	end
	local on = Grid.solve(nodes, wires)
	if not on then
		return nil, "power"
	end
	local duration = math.min(now - (p.factoryAt or now), c.maxSeconds)
	local delta = Tycoon.rate({ built = on }, c.machines) * duration
	local wallet = Wallet.apply(p.money or {}, { [c.currency] = delta }, c.cap)
	if not wallet then
		return nil, "balance"
	end
	local n = table.clone(p)
	n.money = wallet
	n.factoryAt = now
	return n, { earned = delta, seconds = duration, powered = on }
end
function Shift.purchase(p, c, now, id)
	if not G.id(id) then
		return nil, "machine"
	end
	local n, report = Shift.settle(p, c, now)
	if not n then
		return nil, report
	end
	local bought = Tycoon.buy(n, id, c.machines)
	if not bought then
		return nil, "purchase"
	end
	return bought, report
end
return Shift
