-- World | Animate fitted doors, gears, wheels, NPC limbs, hinges and turret pivots without accumulating drift.
-- Call PropMotion.bind on an anchored model clone. Drive rig:at(elapsed) from one update loop and rig:reset() on completion. Use a local copy for purely visual motion.
-- Fitted mechanisms use their stored axes and travel. Older sliding parts
-- use a fraction of the original model height.
local Mechanism = require(script.Parent.Mechanism)
local G = require(script.Parent.Guard)
local M = {}
-- Motion presets
local rules = {
	ArmA = { "swing", "X", 27, 0.86 },
	ArmB = { "swing", "X", -27, 0.86 },
	LegA = { "swing", "X", -25, 0.86 },
	LegB = { "swing", "X", 25, 0.86 },
	Neck = { "swing", "Y", 13, 2.58 },
	WingA = { "swing", "Z", 28, 0.49 },
	WingR = { "swing", "Z", 28, 0.49 },
	WingB = { "swing", "Z", -28, 0.49 },
	WingL = { "swing", "Z", -28, 0.49 },
	Brush = { "swing", "Y", 24, 1.29 },
	Tail = { "swing", "Y", 24, 1.29 },
	Turn = { "swing", "Y", 47, 4.05 },
	Aim = { "lift", "X", 17, 2.025 },
	Lobber_Aim = { "lift", "X", 8, 2.025 },
	SkyRadar_Aim = { "lift", "X", 11, 2.025 },
	FanL = { "turn", "Z", 360, 0.68 },
	FanR = { "turn", "Z", 360, 0.68 },
	Rotor = { "turn", "Z", 360, 4.67 },
	Fan = { "turn", "Y", 360, 0.82 },
	Bar = { "turn", "Y", 360, 3.39 },
	Portcullis = { "slide", "Y", 0.445, 4.2 },
	Spikes = { "slide", "Y", -0.34, 1.47 },
	Jaw = { "lift", "X", 33, 1.72 },
	Lid = { "lift", "X", 71, 4.26 },
	Lamp = { "swing", "Z", 12, 2.1 },
	Bell = { "swing", "Z", 12, 2.1 },
	Piston = { "slide", "Y", -0.144, 1.97 },
	Cap = { "slide", "Y", -0.12, 1.21 },
	Button = { "slide", "Y", -0.18, 1.35 },
	FrontR = { "turn", "X", -360, 1.84 },
	RearR = { "turn", "X", -360, 1.84 },
	FrontL = { "turn", "X", -360, 1.84 },
	RearL = { "turn", "X", -360, 1.84 },
	FrontRight = { "turn", "X", -360, 1.84 },
	FrontLeft = { "turn", "X", -360, 1.84 },
	RearRight = { "turn", "X", -360, 1.84 },
	RearLeft = { "turn", "X", -360, 1.84 },
	WheelR = { "turn", "X", -360, 1.84 },
	WheelL = { "turn", "X", -360, 1.84 },
	SupplyDrone_FrontR = { "turn", "Y", 360, 0.48 },
	SupplyDrone_FrontL = { "turn", "Y", 360, 0.48 },
	SupplyDrone_RearR = { "turn", "Y", 360, 0.48 },
	SupplyDrone_RearL = { "turn", "Y", 360, 0.48 },
	Trigger = { "lift", "Z", -17, 1.68 },
	Hinge = { "lift", "Y", -68, 4.81 },
	Gate = { "lift", "Y", -68, 4.81 },
	Door = { "lift", "Y", -68, 4.81 },
	DoorA = { "lift", "Y", -68, 4.81 },
	DoorB = { "lift", "Y", 68, 4.81 },
	Drawer = { "slide", "Z", -0.385, 3.58 },
	Minute = { "turn", "Z", 360, 4.4 },
	Hour = { "turn", "Z", 360, 52.8 },
	Pull = { "slide", "Y", -0.028, 2.25 },
	Sail = { "swing", "Y", 11, 3.8 },
	OarR = { "swing", "Y", 28, 2.83 },
	OarL = { "swing", "Y", -28, 2.83 },
	Bottom = { "slide", "Y", -0.128, 2.88 },
	Top = { "slide", "Y", 0.158, 2.88 },
	Beacon = { "turn", "Y", 360, 3.57 },
}
-- End presets
local function resolve(name)
	if type(name) ~= "string" then
		return
	end
	local stem = name:gsub("_Glow$", ""):gsub("_Glass$", "")
	local key = stem:match("([^_]+)$") or stem
	return rules[stem] or rules[key], key
end
local function amount(r, t)
	local wave = t % r[4] / r[4]
	if r[1] == "swing" then
		return math.sin(2 * math.pi * wave) * r[3]
	end
	if r[1] == "turn" then
		return wave * r[3]
	end
	return (0.5 - 0.5 * math.cos(2 * math.pi * wave)) * r[3]
end
function M.sample(name, t, height)
	if not G.number(t, 0) or not G.number(height, 0, 8192) then
		return nil
	end
	local rule, part = resolve(name)
	if not rule then
		return nil
	end
	local v = amount(rule, t)
	local slide = rule[1] == "slide"
	return {
		key = part,
		axis = rule[2],
		degrees = if slide then 0 else v,
		studs = if slide then height * v else 0,
		yaw = if part == "Aim" then amount(rules.Turn, t) else 0,
	}
end
function M.offset(pose)
	local x, y, z =
		if pose.axis == "X" then 1 else 0, if pose.axis == "Y" then 1 else 0, if pose.axis == "Z" then 1 else 0
	local r = math.rad(pose.degrees)
	return CFrame.new(x * pose.studs, y * pose.studs, z * pose.studs)
		* CFrame.Angles(0, math.rad(pose.yaw), 0)
		* CFrame.Angles(x * r, y * r, z * r)
end
function M.bind(model)
	-- Bind an anchored Studio template clone after scaling. The Studio importer
	-- gives it a stable WorldPivot. A rig with a PrimaryPart needs Motor6D.
	assert(model:IsA("Model") and not model.PrimaryPart, "Use a fitted model without a PrimaryPart")
	local origin = model:GetPivot()
	local height = model:GetExtentsSize().Y
	local bindings = {}
	local mechanism, count = Mechanism.bind(model)
	local function period(piece)
		local rule = resolve(model.Name .. "_" .. piece)
		return if rule then rule[4] else 4
	end
	for _, item in model:GetDescendants() do
		if item:IsA("BasePart") then
			local parent = item.Parent
			while parent and parent ~= model and parent.Parent ~= model do
				parent = parent.Parent
			end
			if parent and parent ~= model and parent:IsA("Model") and parent:GetAttribute("CrescentMotion") then
				continue
			end
			local rule, key = resolve(item.Name)
			if rule then
				assert(item.Anchored, "Motion requires anchored parts")
				table.insert(
					bindings,
					{ item = item, name = item.Name, key = key, rest = origin:ToObjectSpace(item:GetPivot()) }
				)
			end
		end
	end
	assert(#bindings + count > 0, "No known moving pieces in this model")
	local rig = { mechanisms = mechanism }
	local function set(entry, root, offset)
		if entry.item:IsDescendantOf(model) then
			entry.item:PivotTo(root * entry.rest * offset)
		end
	end
	function rig:at(seconds)
		if not G.number(seconds, 0) then
			return false
		end
		local root = model:GetPivot()
		for _, entry in bindings do
			local pose = M.sample(entry.name, seconds, height)
			if pose then
				set(entry, root, M.offset(pose))
			end
		end
		return mechanism:at(seconds, period)
	end
	-- Only feed trusted offsets. Pass both Turn and Aim for two-axis towers.
	function rig:pose(offsets)
		local root = model:GetPivot()
		for _, entry in bindings do
			local offset = offsets[entry.key]
			if offset then
				set(entry, root, offset)
			end
		end
	end
	function rig:reset()
		local root = model:GetPivot()
		for _, entry in bindings do
			set(entry, root, CFrame.identity)
		end
		return mechanism:reset()
	end
	return rig, #bindings + count
end
return M
