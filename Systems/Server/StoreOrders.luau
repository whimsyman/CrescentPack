-- Economy | Fulfil a fixed-price item order with bounded quantities and an immutable sale receipt.
-- Resolve the item and price from the server store. Commit the balance, bag and the order watermark in one profile update.
local Wallet = require(script.Parent.Wallet)
local Inventory = require(script.Parent.Inventory)
local Guard = require(script.Parent.Guard)
local Orders = {}
function Orders.sell(p, id, qty, revision, store, items, slots)
	if not Guard.integer(revision, 1, 1e12) or revision ~= (p.lastSale or 0) + 1 then
		return nil, "stale"
	end
	local def = Guard.id(id) and store[id]
	if
		not def
		or not Guard.integer(qty, 1, 10000)
		or not Guard.integer(def.price, 1, 1e6)
		or not Guard.id(def.currency)
	then
		return nil, "order"
	end
	local bag = Inventory.apply(p.bag or {}, { [id] = -qty }, items, slots)
	if not bag then
		return nil, "stock"
	end
	local total = def.price * qty
	local wallet = Wallet.apply(p.money or {}, { [def.currency] = total })
	if not wallet then
		return nil, "balance"
	end
	local n = table.clone(p)
	n.bag = bag
	n.money = wallet
	n.lastSale = revision
	return n, table.freeze({ id = id, count = qty, total = total, currency = def.currency, index = revision })
end
return Orders
