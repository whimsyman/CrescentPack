-- Tower defense | Purchase branching upgrades with exclusive paths, cost tracking and a one-time sell refund.
-- Resolve nodes from your server catalogue. Persist the returned tower and wallet together. Use a fresh tower state for each placed object.
local G = require(script.Parent.Guard)
local Wallet = require(script.Parent.Wallet)
local T = {}
function T.new(owner, root, price)
	assert(G.integer(owner, 1) and G.id(root) and G.integer(price, 0, 1e9))
	return { owner = owner, node = root, paid = price, seen = { [root] = true } }
end
function T.upgrade(t, uid, key, tree, wallet)
	if t.sold or uid ~= t.owner or not G.id(key) or t.seen[key] then
		return nil, "locked"
	end
	local node = tree[key]
	if not node or node.parent ~= t.node or not G.integer(node.price, 0, 1e9) or t.paid + node.price > 1e12 then
		return nil, "branch"
	end
	local paid = Wallet.apply(wallet, { Coins = -node.price })
	if not paid then
		return nil, "cost"
	end
	local out = table.clone(t)
	out.paid += node.price
	out.seen = table.clone(t.seen)
	out.seen[key] = true
	out.node = key
	return out, paid
end
function T.sell(t, uid, percent, wallet)
	if t.sold or uid ~= t.owner or not G.integer(percent, 0, 100) then
		return nil
	end
	local paid = Wallet.apply(wallet, { Coins = math.floor(t.paid * percent / 100) })
	if not paid then
		return nil
	end
	local sold = table.clone(t)
	sold.sold = true
	return sold, paid
end
return T
