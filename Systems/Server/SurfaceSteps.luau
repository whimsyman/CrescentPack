-- Feedback | Choose alternating foot contacts from grounded travel and rotate takes for eleven surface sounds.
-- Feed actual horizontal displacement since the previous sample, a grounded flag, the server's material name and a roll from zero to one. Use this only when an animation has no contact markers. Large corrections reset the stride.
local G = require(script.Parent.Guard)
local M = {}
local surfaces = {
	Grass = "grass",
	LeafyGrass = "grass",
	Ground = "gravel",
	Pebble = "gravel",
	Gravel = "gravel",
	Metal = "metal",
	CorrodedMetal = "metal",
	DiamondPlate = "metal",
	Foil = "metal",
	Sand = "sand",
	Mud = "mud",
	Ice = "ice",
	Glacier = "ice",
	Snow = "snow",
	Fabric = "carpet",
	Wood = "planks",
	WoodPlanks = "planks",
	Water = "shallow_water",
}
function M.surface(material)
	return "footstep_" .. (surfaces[material] or "stone")
end
function M.new(stride, takes)
	assert(G.number(stride, 0.5, 20) and G.integer(takes, 1, 64))
	local travel, left, previous = 0, true, {}
	local api = {}
	function api:move(studs, grounded, material, roll)
		if not G.number(studs, 0) or type(grounded) ~= "boolean" or not G.id(material) or not G.number(roll, 0, 1) then
			return nil
		end
		if not grounded or studs > stride * 3 then
			travel = 0
			return nil
		end
		travel += studs
		if travel < stride then
			return nil
		end
		local crossed = math.floor(travel / stride)
		travel %= stride
		local sound = M.surface(material)
		local prior = previous[sound]
		local available = if prior then math.max(1, takes - 1) else takes
		local take = 1 + math.min(available - 1, math.floor(available * roll))
		if prior and takes > 1 and take >= prior then
			take += 1
		end
		previous[sound] = take
		-- A missed frame advances the foot phase without stacking loud transients.
		if crossed % 2 == 1 then
			left = not left
		end
		return { sound = sound, take = take, foot = if left then "Right" else "Left", skipped = crossed - 1 }
	end
	function api:reset()
		travel, left = 0, true
		table.clear(previous)
	end
	return api
end
return M
