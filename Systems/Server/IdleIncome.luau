-- Tycoon | Compute capped offline earnings with fractional carry and clock rollback protection.
-- Use the saved server timestamp and a trusted production rate. Save timestamp and remainder with the awarded balance.
local Guard = require(script.Parent.Guard)
local Wallet = require(script.Parent.Wallet)
local Income = {}
function Income.collect(p, now, rate, cap, currency)
	if not Guard.number(now, p.last or 0) or not Guard.number(rate, 0) or not Guard.number(cap, 0) then
		return nil
	end
	local value = rate * math.min(cap, now - (p.last or now)) + (p.remainder or 0)
	local pay = math.floor(value)
	local balance = Wallet.apply(p.money or {}, { [currency] = pay })
	if not balance then
		return nil
	end
	local nextProfile = table.clone(p)
	nextProfile.money = balance
	nextProfile.remainder = value - pay
	nextProfile.last = now
	return nextProfile, pay
end
return Income
