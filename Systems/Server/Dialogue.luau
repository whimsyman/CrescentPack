-- RPG | Resolve conversation branches with server-side requirements and validated transitions.
-- Filter choices for display and revalidate when selected. Keep any player-written text out of this graph until filtered.
local Dialogue = {}
function Dialogue.options(graph, id, flags)
	local node = graph[id]
	if not node then
		return {}
	end
	local allowed = {}
	for key, option in node.choices or {} do
		if (not option.requires or flags[option.requires]) and graph[option.to] then
			allowed[key] = option
		end
	end
	return allowed
end
function Dialogue.choose(graph, id, key, flags)
	local choice = Dialogue.options(graph, id, flags)[key]
	if not choice then
		return nil
	end
	local nextFlags = table.clone(flags)
	if choice.set then
		nextFlags[choice.set] = true
	end
	return choice.to, nextFlags
end
return Dialogue
