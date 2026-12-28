-- Economy | Commit currency and item bundles together without partial payouts.
-- Treat the returned profile as a replacement. When any check fails keep the old profile intact.
local Wallet = require(script.Parent.Wallet)
local Inventory = require(script.Parent.Inventory)
local Rewards = {}
function Rewards.apply(profile, bundle, config)
	local money, why = Wallet.apply(profile.money or {}, bundle.money or {}, config.cap)
	if not money then
		return nil, why
	end
	local bag, err = Inventory.apply(profile.bag or {}, bundle.items or {}, config.items or {}, config.slots or 0)
	if not bag then
		return nil, err
	end
	local nextProfile = table.clone(profile)
	nextProfile.money = money
	nextProfile.bag = bag
	return nextProfile
end
return Rewards
