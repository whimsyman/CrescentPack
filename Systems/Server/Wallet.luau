-- Economy | Capped integer balances and all-or-nothing debit and credit operations.
-- Keep balances on the server. Batch costs and rewards in one transaction and commit alongside inventory changes.
local Guard = require(script.Parent.Guard)
local Wallet = {}
function Wallet.apply(balance, delta, cap)
	cap = cap or 1000000000000
	if not Guard.integer(cap, 0, 9007199254740991) then
		return nil, "cap"
	end
	local result = table.clone(balance)
	for key, n in delta do
		if not Guard.id(key) or not Guard.integer(n, -cap, cap) then
			return nil, "invalid"
		end
		local before = balance[key] or 0
		if not Guard.integer(before, 0, cap) or n > cap - before or n < -before then
			return nil, "bounds"
		end
		result[key] = before + n
	end
	return result
end
return Wallet
