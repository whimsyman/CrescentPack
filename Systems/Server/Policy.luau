-- Commerce | Guard paid randomized items and paid-item trades with per-player policy results.
-- Pass PolicyService and the actual Player. Refresh at join and recheck before purchases. Offer a nonrandom alternative on any failure.
local Policy = {}
function Policy.read(service, player)
	local ok, info = pcall(function()
		return service:GetPolicyInfoForPlayerAsync(player)
	end)
	if not ok or type(info) ~= "table" then
		return { random = false, trade = false }
	end
	return { random = info.ArePaidRandomItemsRestricted == false, trade = info.IsPaidItemTradingAllowed == true }
end
return Policy
