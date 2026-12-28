-- Foundation | Route a bounded player action through payload checks, a token bucket and a monotonic sequence.
-- Register a fixed handler table on the server. Handlers must validate game state and avoid yielding across commits. Forget disconnected players.
local Guard = require(script.Parent.Guard)
local Rate = require(script.Parent.RateLimit)
local Router = {}
function Router.new(routes, capacity, refill)
	local limit = Rate.new(capacity, refill)
	local seen = {}
	local api = {}
	function api:receive(actor, now, packet)
		if not limit:allow(actor, now) then
			return false, "slow"
		end
		if
			not Guard.only(packet, { name = true, sequence = true, body = true })
			or not Guard.id(packet.name)
			or not Guard.integer(packet.sequence, 1, 2 ^ 31)
		then
			return false, "packet"
		end
		local route = routes[packet.name]
		if not route or not Guard.only(packet.body, route.keys) or not route.validate(packet.body) then
			return false, "payload"
		end
		if packet.sequence ~= (seen[actor] or 0) + 1 then
			return false, "sequence"
		end
		seen[actor] = packet.sequence
		return true, route.run(actor, packet.body)
	end
	function api:leave(actor)
		seen[actor] = nil
		limit:forget(actor)
	end
	return api
end
return Router
