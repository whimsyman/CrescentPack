-- Multiplayer | Run map voting, a balanced roster, round-scoped score events and exactly one result at the server deadline.
-- Update connected ratings on every join or removal and advance with server time. Use a server event number per round. Tied scores return no winner.
local G = require(script.Parent.Guard)
local Rounds = require(script.Parent.RoundFlow)
local Vote = require(script.Parent.MapVote)
local Draft = require(script.Parent.TeamDraft)
local Match = {}
function Match.new(c)
	assert(G.integer(c.teams, 2, 32) and c.minimum >= c.teams and #c.maps > 0)
	local flow = Rounds.new(c)
	local ratings, eligible = {}, {}
	local poll, map = nil, nil
	local byUser, scores, seq = {}, {}, 0
	local api = {}
	function api:set(user, rating)
		assert(G.integer(user, 1))
		if rating == nil then
			ratings[user] = nil
			eligible[user] = nil
			byUser[user] = nil
			if poll then
				poll:remove(user)
			end
		else
			assert(G.number(rating, 0))
			ratings[user] = rating
			eligible[user] = true
		end
	end
	function api:vote(user, choice, now)
		return poll ~= nil and G.number(now, flow.last) and poll:cast(user, choice, now, eligible[user])
	end
	function api:tick(now)
		local n = 0
		for _ in (if flow.phase == "active" then byUser else ratings) do
			n += 1
		end
		local phase = flow:tick(now, n)
		if phase == "countdown" then
			poll = Vote.new(c.maps, flow.deadline)
		elseif phase == "waiting" then
			poll, map = nil, nil
			byUser, scores, seq = {}, {}, 0
		elseif phase == "active" then
			map = poll:tally()
			poll = nil
			for team, r in ipairs(Draft.balance(ratings, c.teams)) do
				scores[team] = 0
				for _, user in ipairs(r.members) do
					byUser[user] = team
				end
			end
			return { phase = phase, id = flow.index, map = map, teams = table.clone(byUser), deadline = flow.deadline }
		elseif phase == "results" then
			local winner, high = nil, -1
			for team, value in ipairs(scores) do
				if value > high then
					winner, high = team, value
				elseif value == high then
					winner = nil
				end
			end
			return { phase = phase, id = flow.index, map = map, winner = winner, scores = table.clone(scores) }
		end
		if phase then
			return { phase = phase, id = flow.index, deadline = flow.deadline }
		end
		return nil
	end
	function api:point(user, id, event, now, count)
		local team = byUser[user]
		if
			not team
			or flow.phase ~= "active"
			or id ~= flow.index
			or event ~= seq + 1
			or not G.number(now, flow.last)
			or now >= flow.deadline
			or not G.integer(count, 1, 10000)
		then
			return false
		end
		seq = event
		flow.last = now
		scores[team] += count
		return true
	end
	return api
end
return Match
