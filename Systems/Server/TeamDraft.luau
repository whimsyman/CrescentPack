-- Multiplayer | Snake draft teams using ratings, then balance sizes and rating totals.
-- Give each user one server-owned rating. Break ties by user ID to make a seeded replay unnecessary.
local Guard = require(script.Parent.Guard)
local Draft = {}
function Draft.balance(ratings, n)
	assert(Guard.integer(n, 2, 32))
	local roster, teams = {}, {}
	for i = 1, n do
		teams[i] = { members = {}, total = 0 }
	end
	for user, rating in ratings do
		assert(Guard.integer(user, 1) and Guard.number(rating))
		table.insert(roster, user)
	end
	table.sort(roster, function(a, b)
		return ratings[a] > ratings[b] or (ratings[a] == ratings[b] and a < b)
	end)
	for _, user in roster do
		local best = teams[1]
		for _, t in teams do
			if #t.members < #best.members or (#t.members == #best.members and t.total < best.total) then
				best = t
			end
		end
		table.insert(best.members, user)
		best.total += ratings[user]
	end
	return teams
end
return Draft
