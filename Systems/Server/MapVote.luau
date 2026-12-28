-- Multiplayer | Accept one revisable vote per eligible user and resolve ties in a preset order.
-- Shuffle the candidate list before opening votes. Remove departures before tallying and close with a server deadline.
local Vote = {}
function Vote.new(options, deadline)
	assert(#options > 0)
	local ballots = {}
	local poll = {}
	function poll:cast(user, map, now, eligible)
		if eligible ~= true or now >= deadline or not table.find(options, map) then
			return false
		end
		ballots[user] = map
		return true
	end
	function poll:remove(id)
		ballots[id] = nil
	end
	function poll:tally()
		local counts = {}
		for _, id in options do
			counts[id] = 0
		end
		for _, id in ballots do
			counts[id] += 1
		end
		local winner = options[1]
		for _, id in options do
			if counts[id] > counts[winner] then
				winner = id
			end
		end
		return winner, counts
	end
	return poll
end
return Vote
