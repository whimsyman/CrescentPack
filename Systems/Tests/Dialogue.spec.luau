-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local g = { hi = { choices = { enter = { requires = "key", to = "end", set = "seen" } } }, ["end"] = {} }
	assert(not M.choose(g, "hi", "enter", {}))
	local id, flags = M.choose(g, "hi", "enter", { key = true })
	assert(id == "end" and flags.seen)
end
