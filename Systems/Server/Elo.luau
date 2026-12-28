-- Competition | Calculate zero-sum rating changes for wins, losses and draws with configurable K.
-- Commit both outcomes once per completed match. Exclude abandoned placement games if your matchmaking rules require it.
local Guard = require(script.Parent.Guard)
local Elo = {}
function Elo.update(a, b, score, k)
	if not Guard.number(a) or not Guard.number(b) or not Guard.number(k, 1, 256) then
		return nil
	end
	if score ~= 0 and score ~= 0.5 and score ~= 1 then
		return nil
	end
	local expected = 1 / (1 + 10 ^ ((b - a) / 400))
	local delta = math.round(k * (score - expected))
	return a + delta, b - delta, delta
end
return Elo
