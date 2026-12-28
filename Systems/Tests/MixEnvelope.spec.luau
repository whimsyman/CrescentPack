-- Pure Luau. Exercise fresh state and failure cases.
return function(M)
	local b = M.new(0.5, 2)
	assert(b:set("voice", 0.5, 0) and b:value(0) == 1)
	assert(b:value(0.25) == 0.75)
	assert(b:set("alarm", 0, 0.25) and b:value(0.25) == 0.75)
	assert(b:set("map", 0.9, 0.5) and b:value(0.75) == 0)
	assert(b:set("map", nil, 1) and b:value(1) == 0)
	assert(b:set("alarm", nil, 1) and b:value(2) == 0.25)
	assert(not b:set("voice", nil, 1.5) and not b:set("invalid", math.huge, 2))
	assert(b:value(3) == 0.5 and b:set("voice", nil, 3) and b:value(5) == 1)
	local snap = M.new(0, 0)
	assert(snap:set("one", 0, 0) and snap:value(0) == 0 and snap:set("one", nil, 1) and snap:value(1) == 1)
end
