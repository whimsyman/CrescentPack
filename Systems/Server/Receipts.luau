-- Persistence | Deduplicate developer product grants by purchase ID alongside the saved reward.
-- Run inside ProfileStore.update. Return PurchaseGranted only after a successful durable commit. Keep one ProcessReceipt handler and monitor profile size.
local Rewards = require(script.Parent.Rewards)
local Guard = require(script.Parent.Guard)
local Receipts = {}
function Receipts.apply(profile, config, receipt, user)
	local k = receipt.PurchaseId
	if type(k) ~= "string" or k == "" or not Guard.integer(user, 1) or receipt.PlayerId ~= user then
		return nil, "identity"
	end
	local granted = profile.purchases or {}
	if granted[k] then
		if granted[k] ~= receipt.ProductId then
			return nil, "mismatch"
		end
		return profile, "duplicate"
	end
	local product = config.products[receipt.ProductId]
	if not product then
		return nil, "unknown"
	end
	local nextProfile, why = Rewards.apply(profile, product, config)
	if not nextProfile then
		return nil, why
	end
	nextProfile.purchases = table.clone(granted)
	nextProfile.purchases[k] = receipt.ProductId
	return nextProfile, "granted"
end
return Receipts
