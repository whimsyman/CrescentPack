-- Progression | Grant earned free or premium pass tiers with independent claim records.
-- Verify ownership on the server. Use a new season ID for each track and never trust a premium flag from a client.
local Guard = require(script.Parent.Guard)
local Rewards = require(script.Parent.Rewards)
local Pass = {}
function Pass.claim(p, c, tier, lane, owned)
	local season = c.season
	if not Guard.integer(tier, 1, #season.track) then
		return nil
	end
	if lane ~= "free" and (lane ~= "premium" or owned ~= true) then
		return nil
	end
	local row = season.track[tier]
	local key = season.id .. "/" .. tier .. "/" .. lane
	if
		(p.claimed or {})[key]
		or (p.points or {})[season.id] == nil
		or p.points[season.id] < row.points
		or not row[lane]
	then
		return nil
	end
	local n = Rewards.apply(p, row[lane], c)
	if not n then
		return nil
	end
	n.claimed = table.clone(p.claimed or {})
	n.claimed[key] = true
	return n
end
return Pass
