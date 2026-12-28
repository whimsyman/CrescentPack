-- Progression | Redeem bounded case-insensitive promo codes with activation, expiry and replay checks.
-- Store the catalog in server-only config. Apply RateLimit before exposing code validation through a remote.
local Guard = require(script.Parent.Guard)
local Rewards = require(script.Parent.Rewards)
local Codes = {}
function Codes.claim(p, code, now, c)
	if not Guard.id(code) or not Guard.number(now) then
		return nil
	end
	code = string.upper(code)
	local row = c.codes[code]
	if not row or now < (row.opens or 0) or now >= (row.expires or math.huge) or (p.redeemed or {})[code] then
		return nil
	end
	local n, err = Rewards.apply(p, row.reward, c)
	if not n then
		return nil, err
	end
	n.redeemed = table.clone(p.redeemed or {})
	n.redeemed[code] = true
	return n
end
return Codes
