-- Progression | Queue expiring server rewards and claim currency and items together with a durable claim marker.
-- Persist the returned inbox, inventory and wallet in one profile revision. Keep claim IDs until the originating job can no longer retry.
local G = require(script.Parent.Guard)
local Wallet = require(script.Parent.Wallet)
local Inventory = require(script.Parent.Inventory)
local Mail = {}
function Mail.queue(box, key, expires, cash, items)
	if not G.id(key) or box[key] or not G.integer(expires, 1) then
		return nil
	end
	local count = 0
	for _ in box do
		count += 1
	end
	if count >= 512 then
		return nil, "archive"
	end
	for _, grants in { cash, items } do
		for id, n in grants do
			if not G.id(id) or not G.integer(n, 1, 1e6) then
				return nil, "invalid"
			end
		end
	end
	local n = table.clone(box)
	n[key] = { expires = expires, cash = table.clone(cash), items = table.clone(items) }
	return n
end
function Mail.claim(box, key, now, wallet, bag, catalog, capacity)
	if not G.id(key) or not G.integer(now, 0) then
		return nil, "input"
	end
	local mail = box[key]
	if not mail or mail.claimed or now >= mail.expires then
		return nil, "unavailable"
	end
	local money = Wallet.apply(wallet, mail.cash)
	if not money then
		return nil, "wallet"
	end
	local inventory = Inventory.apply(bag, mail.items, catalog, capacity)
	if not inventory then
		return nil, "inventory"
	end
	local n = table.clone(box)
	n[key] = { claimed = now, expires = mail.expires }
	return { box = n, wallet = money, bag = inventory }
end
return Mail
