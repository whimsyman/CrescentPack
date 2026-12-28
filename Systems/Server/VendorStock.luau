-- Economy | Sell limited inventory with restock intervals, purchase caps and quotes tied to the current rotation.
-- Keep the stock on the server. Use one rotation per catalogue listing and commit the returned stock and balance in the same server operation as item delivery.
local G = require(script.Parent.Guard)
local Wallet = require(script.Parent.Wallet)
local Stock = {}
function Stock.quote(def, old, now)
	if
		not G.integer(now, 0, 1e12)
		or not G.integer(def.interval, 1, 8640000)
		or not G.integer(def.limit, 1, 100000)
	then
		return nil
	end
	local epoch = math.floor(now / def.interval)
	if old and old.epoch > epoch then
		return nil
	end
	if old and old.epoch == epoch then
		return old
	end
	return { epoch = epoch, left = def.limit, orders = {} }
end
function Stock.buy(def, old, balance, user, expected, qty, now)
	local current = Stock.quote(def, old, now)
	if not current or expected ~= current.epoch then
		return nil, "refresh"
	end
	if
		not G.integer(user, 1)
		or not G.integer(qty, 1, current.left)
		or not G.integer(def.price, 1, 1e7)
		or not G.id(def.currency)
	then
		return nil, "unavailable"
	end
	local used = current.orders[user] or 0
	if used + qty > (def.perUser or def.limit) then
		return nil, "cap"
	end
	local paid = Wallet.apply(balance, { [def.currency] = -qty * def.price })
	if not paid then
		return nil, "funds"
	end
	local orders = table.clone(current.orders)
	orders[user] = used + qty
	return { epoch = current.epoch, left = current.left - qty, orders = orders }, paid
end
return Stock
