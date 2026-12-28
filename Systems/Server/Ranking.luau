-- Competition | Sort high scores or best times with stable tie breaks and shared competition ranks.
-- Build a server snapshot. For global persistence, source rows from a separate ordered store and cache the page.
local Guard = require(script.Parent.Guard)
local Ranking = {}
function Ranking.top(scores, limit, lowerWins)
	assert(Guard.integer(limit, 1, 1000))
	local ordered = {}
	for user, score in scores do
		if Guard.number(score) and Guard.integer(user, 1) then
			table.insert(ordered, { user = user, score = score })
		end
	end
	table.sort(ordered, function(a, b)
		if a.score == b.score then
			return a.user < b.user
		end
		return if lowerWins then a.score < b.score else a.score > b.score
	end)
	for i = #ordered, limit + 1, -1 do
		ordered[i] = nil
	end
	local rank = 0
	for i, row in ordered do
		if i == 1 or row.score ~= ordered[i - 1].score then
			rank = i
		end
		row.rank = rank
	end
	return ordered
end
return Ranking
