-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local mock = {
		GetPolicyInfoForPlayerAsync = function()
			return { ArePaidRandomItemsRestricted = false }
		end,
	}
	assert(M.read(mock, {}).random and not M.read(mock, {}).trade)
	assert(not M.read({}, {}).random)
	mock.GetPolicyInfoForPlayerAsync = function()
		return { ArePaidRandomItemsRestricted = true, IsPaidItemTradingAllowed = true }
	end
	assert(not M.read(mock, {}).random and M.read(mock, {}).trade)
end
